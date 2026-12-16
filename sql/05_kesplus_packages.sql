-- ============================================================
-- 《校园高频拼车与信用履约系统》 - KES Plus PL/SQL 业务包与个人档案函数
-- 6 个标准包: pkg_cp_student / pkg_cp_location / pkg_cp_trip /
--            pkg_cp_booking / pkg_cp_dispute / pkg_cp_credit_log
-- ============================================================

-- 辅助函数: 供欢迎页查询学生个人信用与行程统计
CREATE OR REPLACE FUNCTION "carpool"."fn_get_student_profile"(p_student_no varchar)
RETURNS jsonb AS $$
DECLARE
    v_stu       RECORD;
    v_my_trips  integer := 0;
    v_my_books  integer := 0;
    v_pending_d integer := 0;
BEGIN
    SELECT * INTO v_stu FROM "base"."cp_student" WHERE "student_no" = p_student_no;

    IF NOT FOUND THEN
        RETURN jsonb_build_object(
            'status',        'Success',
            'found',         false,
            'studentNo',     COALESCE(p_student_no, ''),
            'studentName',   COALESCE(p_student_no, '平台用户'),
            'creditScore',   100,
            'accountStatus', 'ADMIN',
            'myTrips',       (SELECT COUNT(*)::integer FROM "carpool"."cp_trip"),
            'myBookings',    (SELECT COUNT(*)::integer FROM "carpool"."cp_booking" WHERE "booking_status" = 'CONFIRMED'),
            'pendingDisputes', (SELECT COUNT(*)::integer FROM "carpool"."cp_dispute" WHERE "dispute_status" = 'PENDING')
        );
    END IF;

    SELECT COUNT(*)::integer INTO v_my_trips FROM "carpool"."cp_trip" WHERE "creator_no" = p_student_no;
    SELECT COUNT(*)::integer INTO v_my_books FROM "carpool"."cp_booking" WHERE "passenger_no" = p_student_no AND "booking_status" = 'CONFIRMED';
    SELECT COUNT(*)::integer INTO v_pending_d FROM "carpool"."cp_dispute" WHERE ("reporter_no" = p_student_no OR "target_no" = p_student_no) AND "dispute_status" = 'PENDING';

    RETURN jsonb_build_object(
        'status',          'Success',
        'found',           true,
        'studentNo',       v_stu."student_no",
        'studentName',     v_stu."student_name",
        'college',         COALESCE(v_stu."college", ''),
        'phone',           COALESCE(v_stu."phone", ''),
        'creditScore',     v_stu."credit_score",
        'accountStatus',   v_stu."account_status",
        'myTrips',         v_my_trips,
        'myBookings',      v_my_books,
        'pendingDisputes', v_pending_d
    );
END;
$$ LANGUAGE plsql;

-- ============================================================
-- 1. base.pkg_cp_student
-- ============================================================
CREATE OR REPLACE PACKAGE "base"."pkg_cp_student" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := 'cp_student';
    PK_COLUMN_NAME VARCHAR := 'id';
    CONDITIONS JSON := '[{"blurry":"student_no","queryType":"Like","keyName":"studentNo"},{"blurry":"student_name","queryType":"Like","keyName":"studentName"},{"blurry":"account_status","queryType":"=","keyName":"accountStatus"}]'::JSON;
end;
/

CREATE OR REPLACE PACKAGE BODY "base"."pkg_cp_student" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        moduleCode$ varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        moduleCode$ := COALESCE(NULLIF(jsonData->>'moduleCode',''), 'base');
        _data := jsonData::jsonb || jsonb_build_object(
            'id', id,
            'moduleCode', moduleCode$,
            'deptId', COALESCE(NULLIF(jsonData->>'deptId',''), '0'),
            'creditScore', COALESCE((jsonData->>'creditScore')::int, 100),
            'accountStatus', COALESCE(NULLIF(jsonData->>'accountStatus',''), 'NORMAL')
        );
        call kesplus_platform.crud.save('base', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del('base', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    declare
        _data jsonb;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        _data := jsonData::jsonb;
        call kesplus_platform.crud.update('base', TB_NAME, PK_COLUMN_NAME, _data::json);
        return get_by_id(_data->>'id');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id('base', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        condition_sql varchar;
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := "kesplus_platform"."utils".sql_camel_select_date_format('base', TB_NAME);
        if jsonData is not null then
            condition_sql := kesplus_platform.search_model.getConditionSql(jsonData, CONDITIONS);
            if "kesplus_platform"."utils".str_is_not_empty(condition_sql) then
                execute_sql := format('%s where %s', execute_sql, condition_sql);
            end if;
        end if;
        execute_sql := execute_sql || ' order by "student_no" asc';
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, '[]'::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := '1=1';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>'pageIndex')::int, 1);
            v_page_size  := COALESCE((jsonData->>'pageSize')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'studentNo') then
                condition_sql := condition_sql || ' and "student_no" like ' || quote_literal('%' || (jsonData->>'studentNo') || '%');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'studentName') then
                condition_sql := condition_sql || ' and "student_name" like ' || quote_literal('%' || (jsonData->>'studentName') || '%');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'accountStatus') then
                condition_sql := condition_sql || ' and "account_status" = ' || quote_literal(jsonData->>'accountStatus');
            end if;
        end if;
        execute_sql := 'select "id" as "id","dept_id" as "deptId","module_code" as "moduleCode",'
            || '"student_no" as "studentNo","student_name" as "studentName","phone" as "phone",'
            || '"college" as "college","credit_score" as "creditScore","account_status" as "accountStatus",'
            || 'to_char("created_at", ''YYYY-MM-DD HH24:MI'') as "createdAt"'
            || ' from "base"."cp_student" where ' || condition_sql || ' order by "credit_score" desc, "student_no" asc';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
/

-- ============================================================
-- 2. base.pkg_cp_location
-- ============================================================
CREATE OR REPLACE PACKAGE "base"."pkg_cp_location" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := 'cp_location';
    PK_COLUMN_NAME VARCHAR := 'id';
    CONDITIONS JSON := '[{"blurry":"loc_code","queryType":"Like","keyName":"locCode"},{"blurry":"loc_name","queryType":"Like","keyName":"locName"},{"blurry":"zone_type","queryType":"=","keyName":"zoneType"},{"blurry":"is_active","queryType":"=","keyName":"isActive"}]'::JSON;
end;
/

CREATE OR REPLACE PACKAGE BODY "base"."pkg_cp_location" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        moduleCode$ varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        moduleCode$ := COALESCE(NULLIF(jsonData->>'moduleCode',''), 'base');
        _data := jsonData::jsonb || jsonb_build_object(
            'id', id,
            'moduleCode', moduleCode$,
            'deptId', COALESCE(NULLIF(jsonData->>'deptId',''), '0'),
            'isActive', COALESCE(NULLIF(jsonData->>'isActive',''), '1')
        );
        call kesplus_platform.crud.save('base', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del('base', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        call kesplus_platform.crud.update('base', TB_NAME, PK_COLUMN_NAME, jsonData);
        return get_by_id(jsonData->>'id');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id('base', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        condition_sql varchar := '1=1';
        execute_sql varchar;
        result_json json;
    begin
        if jsonData is not null then
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'isActive') then
                condition_sql := condition_sql || ' and "is_active" = ' || quote_literal(jsonData->>'isActive');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'zoneType') then
                condition_sql := condition_sql || ' and "zone_type" = ' || quote_literal(jsonData->>'zoneType');
            end if;
        else
            condition_sql := '"is_active" = ''1''';
        end if;
        execute_sql := 'select "id" as "id","loc_code" as "locCode","loc_name" as "locName",'
            || '"zone_type" as "zoneType","is_active" as "isActive"'
            || ' from "base"."cp_location" where ' || condition_sql || ' order by "zone_type", "loc_code"';
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, '[]'::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := '1=1';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>'pageIndex')::int, 1);
            v_page_size  := COALESCE((jsonData->>'pageSize')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'locCode') then
                condition_sql := condition_sql || ' and "loc_code" like ' || quote_literal('%' || (jsonData->>'locCode') || '%');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'locName') then
                condition_sql := condition_sql || ' and "loc_name" like ' || quote_literal('%' || (jsonData->>'locName') || '%');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'zoneType') then
                condition_sql := condition_sql || ' and "zone_type" = ' || quote_literal(jsonData->>'zoneType');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'isActive') then
                condition_sql := condition_sql || ' and "is_active" = ' || quote_literal(jsonData->>'isActive');
            end if;
        end if;
        execute_sql := 'select "id" as "id","dept_id" as "deptId","module_code" as "moduleCode",'
            || '"loc_code" as "locCode","loc_name" as "locName","zone_type" as "zoneType",'
            || '"is_active" as "isActive", to_char("created_at", ''YYYY-MM-DD HH24:MI'') as "createdAt"'
            || ' from "base"."cp_location" where ' || condition_sql || ' order by "zone_type", "loc_code"';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
/

-- ============================================================
-- 3. carpool.pkg_cp_trip (核心拼车大厅 - 多表 JOIN + 模糊/范围/k-picker 筛选)
-- ============================================================
CREATE OR REPLACE PACKAGE "carpool"."pkg_cp_trip" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := 'cp_trip';
    PK_COLUMN_NAME VARCHAR := 'id';
end;
/

CREATE OR REPLACE PACKAGE BODY "carpool"."pkg_cp_trip" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        v_trip_code varchar;
        v_total int;
        v_remain int;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        v_total := COALESCE((jsonData->>'totalSeats')::int, 4);
        v_remain := COALESCE((jsonData->>'remainSeats')::int, GREATEST(v_total - 1, 0));
        v_trip_code := COALESCE(NULLIF(jsonData->>'tripCode',''), 'TR' || to_char(CURRENT_TIMESTAMP,'YYYYMMDDHH24MISS') || substr(lower(sys_guid()),1,4));
        _data := jsonData::jsonb || jsonb_build_object(
            'id', id,
            'moduleCode', COALESCE(NULLIF(jsonData->>'moduleCode',''), 'carpool'),
            'deptId', COALESCE(NULLIF(jsonData->>'deptId',''), '0'),
            'tripCode', v_trip_code,
            'remainSeats', v_remain,
            'tripStatus', COALESCE(NULLIF(jsonData->>'tripStatus',''), 'OPEN')
        );
        call kesplus_platform.crud.save('carpool', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del('carpool', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        call kesplus_platform.crud.update('carpool', TB_NAME, PK_COLUMN_NAME, jsonData);
        return get_by_id(jsonData->>'id');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id('carpool', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := 'select t."id" as "id", t."trip_code" as "tripCode",'
            || ' l1."loc_name" || '' → '' || l2."loc_name" || '' ('' || t."trip_code" || '')'' as "tripLabel",'
            || ' t."trip_status" as "tripStatus", t."remain_seats" as "remainSeats"'
            || ' from "carpool"."cp_trip" t'
            || ' join "base"."cp_location" l1 on t."start_loc_code" = l1."loc_code"'
            || ' join "base"."cp_location" l2 on t."dest_loc_code" = l2."loc_code"'
            || ' order by t."depart_time" desc';
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, '[]'::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := '1=1';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>'pageIndex')::int, 1);
            v_page_size  := COALESCE((jsonData->>'pageSize')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'startLocCode') then
                condition_sql := condition_sql || ' and t."start_loc_code" = ' || quote_literal(jsonData->>'startLocCode');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'destLocCode') then
                condition_sql := condition_sql || ' and t."dest_loc_code" = ' || quote_literal(jsonData->>'destLocCode');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'tripStatus') then
                condition_sql := condition_sql || ' and t."trip_status" = ' || quote_literal(jsonData->>'tripStatus');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'creatorNo') then
                condition_sql := condition_sql || ' and t."creator_no" = ' || quote_literal(jsonData->>'creatorNo');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'remark') then
                condition_sql := condition_sql || ' and (coalesce(t."remark",'''') like ' || quote_literal('%' || (jsonData->>'remark') || '%')
                    || ' or l2."loc_name" like ' || quote_literal('%' || (jsonData->>'remark') || '%')
                    || ' or t."trip_code" like ' || quote_literal('%' || (jsonData->>'remark') || '%') || ')';
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'departTimeStart') then
                condition_sql := condition_sql || ' and t."depart_time" >= ' || quote_literal(jsonData->>'departTimeStart') || '::timestamp';
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'departTimeEnd') then
                condition_sql := condition_sql || ' and t."depart_time" <= ' || quote_literal(jsonData->>'departTimeEnd') || '::timestamp';
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'avgPriceMin') then
                condition_sql := condition_sql || ' and "carpool"."fn_calc_avg_price_num"(t."trip_code") >= ' || ((jsonData->>'avgPriceMin')::numeric)::text;
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'avgPriceMax') then
                condition_sql := condition_sql || ' and "carpool"."fn_calc_avg_price_num"(t."trip_code") <= ' || ((jsonData->>'avgPriceMax')::numeric)::text;
            end if;
        end if;
        execute_sql := 'select t."id" as "id", t."dept_id" as "deptId", t."module_code" as "moduleCode",'
            || ' t."trip_code" as "tripCode", t."creator_no" as "creatorNo",'
            || ' s."student_name" as "creatorName", s."credit_score" as "creatorCredit",'
            || ' t."start_loc_code" as "startLocCode", l1."loc_name" as "startLocName",'
            || ' t."dest_loc_code" as "destLocCode", l2."loc_name" as "destLocName",'
            || ' to_char(t."depart_time", ''YYYY-MM-DD HH24:MI'') as "departTime",'
            || ' t."total_seats" as "totalSeats", t."remain_seats" as "remainSeats",'
            || ' (t."total_seats" - t."remain_seats") as "occupiedSeats",'
            || ' t."est_total_fee" as "estTotalFee",'
            || ' "carpool"."fn_calc_avg_price_num"(t."trip_code") as "avgPrice",'
            || ' t."trip_status" as "tripStatus", t."remark" as "remark",'
            || ' to_char(t."created_at", ''YYYY-MM-DD HH24:MI'') as "createdAt"'
            || ' from "carpool"."cp_trip" t'
            || ' join "base"."cp_location" l1 on t."start_loc_code" = l1."loc_code"'
            || ' join "base"."cp_location" l2 on t."dest_loc_code" = l2."loc_code"'
            || ' join "base"."cp_student" s on t."creator_no" = s."student_no"'
            || ' where ' || condition_sql
            || ' order by case t."trip_status" when ''OPEN'' then 1 when ''FULL'' then 2 when ''COMPLETED'' then 3 else 4 end, t."depart_time" asc';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
/

-- ============================================================
-- 4. carpool.pkg_cp_booking (我的占座订单 - JOIN 路线与乘车人)
-- ============================================================
CREATE OR REPLACE PACKAGE "carpool"."pkg_cp_booking" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := 'cp_booking';
    PK_COLUMN_NAME VARCHAR := 'id';
end;
/

CREATE OR REPLACE PACKAGE BODY "carpool"."pkg_cp_booking" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        v_code varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        v_code := COALESCE(NULLIF(jsonData->>'bookingCode',''), 'BK' || to_char(CURRENT_TIMESTAMP,'YYYYMMDDHH24MISS') || substr(lower(sys_guid()),1,4));
        _data := jsonData::jsonb || jsonb_build_object(
            'id', id,
            'moduleCode', COALESCE(NULLIF(jsonData->>'moduleCode',''), 'carpool'),
            'deptId', COALESCE(NULLIF(jsonData->>'deptId',''), '0'),
            'bookingCode', v_code,
            'seatCount', COALESCE((jsonData->>'seatCount')::int, 1),
            'bookingStatus', COALESCE(NULLIF(jsonData->>'bookingStatus',''), 'CONFIRMED')
        );
        call kesplus_platform.crud.save('carpool', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del('carpool', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        call kesplus_platform.crud.update('carpool', TB_NAME, PK_COLUMN_NAME, jsonData);
        return get_by_id(jsonData->>'id');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id('carpool', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := "kesplus_platform"."utils".sql_camel_select_date_format('carpool', TB_NAME);
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, '[]'::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := '1=1';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>'pageIndex')::int, 1);
            v_page_size  := COALESCE((jsonData->>'pageSize')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'tripCode') then
                condition_sql := condition_sql || ' and b."trip_code" like ' || quote_literal('%' || (jsonData->>'tripCode') || '%');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'passengerNo') then
                condition_sql := condition_sql || ' and b."passenger_no" like ' || quote_literal('%' || (jsonData->>'passengerNo') || '%');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'bookingStatus') then
                condition_sql := condition_sql || ' and b."booking_status" = ' || quote_literal(jsonData->>'bookingStatus');
            end if;
        end if;
        execute_sql := 'select b."id" as "id", b."dept_id" as "deptId", b."module_code" as "moduleCode",'
            || ' b."booking_code" as "bookingCode", b."trip_code" as "tripCode",'
            || ' b."passenger_no" as "passengerNo", s."student_name" as "passengerName",'
            || ' l1."loc_name" as "startLocName", l2."loc_name" as "destLocName",'
            || ' to_char(t."depart_time", ''YYYY-MM-DD HH24:MI'') as "departTime",'
            || ' t."trip_status" as "tripStatus", b."seat_count" as "seatCount",'
            || ' b."booking_status" as "bookingStatus",'
            || ' to_char(b."joined_at", ''YYYY-MM-DD HH24:MI'') as "joinedAt"'
            || ' from "carpool"."cp_booking" b'
            || ' join "carpool"."cp_trip" t on b."trip_code" = t."trip_code"'
            || ' join "base"."cp_location" l1 on t."start_loc_code" = l1."loc_code"'
            || ' join "base"."cp_location" l2 on t."dest_loc_code" = l2."loc_code"'
            || ' join "base"."cp_student" s on b."passenger_no" = s."student_no"'
            || ' where ' || condition_sql
            || ' order by b."joined_at" desc';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
/

-- ============================================================
-- 5. carpool.pkg_cp_dispute (违约申诉仲裁 - JOIN 双方姓名与目标信用分)
-- ============================================================
CREATE OR REPLACE PACKAGE "carpool"."pkg_cp_dispute" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := 'cp_dispute';
    PK_COLUMN_NAME VARCHAR := 'id';
end;
/

CREATE OR REPLACE PACKAGE BODY "carpool"."pkg_cp_dispute" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        v_code varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        v_code := COALESCE(NULLIF(jsonData->>'disputeCode',''), 'DP' || to_char(CURRENT_TIMESTAMP,'YYYYMMDDHH24MISS') || substr(lower(sys_guid()),1,4));
        _data := jsonData::jsonb || jsonb_build_object(
            'id', id,
            'moduleCode', COALESCE(NULLIF(jsonData->>'moduleCode',''), 'carpool'),
            'deptId', COALESCE(NULLIF(jsonData->>'deptId',''), '0'),
            'disputeCode', v_code,
            'disputeStatus', COALESCE(NULLIF(jsonData->>'disputeStatus',''), 'PENDING')
        );
        call kesplus_platform.crud.save('carpool', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del('carpool', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    declare
        _data jsonb;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        _data := jsonData::jsonb;
        if (_data->>'disputeStatus') in ('APPROVED','REJECTED') and "kesplus_platform"."utils".str_is_blank(_data->>'handledAt') then
            _data := _data || jsonb_build_object('handledAt', to_char(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS'));
        end if;
        call kesplus_platform.crud.update('carpool', TB_NAME, PK_COLUMN_NAME, _data::json);
        return get_by_id(_data->>'id');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id('carpool', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := "kesplus_platform"."utils".sql_camel_select_date_format('carpool', TB_NAME);
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, '[]'::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := '1=1';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>'pageIndex')::int, 1);
            v_page_size  := COALESCE((jsonData->>'pageSize')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'tripCode') then
                condition_sql := condition_sql || ' and d."trip_code" like ' || quote_literal('%' || (jsonData->>'tripCode') || '%');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'disputeStatus') then
                condition_sql := condition_sql || ' and d."dispute_status" = ' || quote_literal(jsonData->>'disputeStatus');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'reason') then
                condition_sql := condition_sql || ' and d."reason" like ' || quote_literal('%' || (jsonData->>'reason') || '%');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'targetNo') then
                condition_sql := condition_sql || ' and d."target_no" like ' || quote_literal('%' || (jsonData->>'targetNo') || '%');
            end if;
        end if;
        execute_sql := 'select d."id" as "id", d."dept_id" as "deptId", d."module_code" as "moduleCode",'
            || ' d."dispute_code" as "disputeCode", d."trip_code" as "tripCode",'
            || ' d."reporter_no" as "reporterNo", sr."student_name" as "reporterName",'
            || ' d."target_no" as "targetNo", st."student_name" as "targetName", st."credit_score" as "targetCredit",'
            || ' d."reason" as "reason", d."dispute_status" as "disputeStatus",'
            || ' d."admin_note" as "adminNote",'
            || ' to_char(d."handled_at", ''YYYY-MM-DD HH24:MI'') as "handledAt",'
            || ' to_char(d."created_at", ''YYYY-MM-DD HH24:MI'') as "createdAt"'
            || ' from "carpool"."cp_dispute" d'
            || ' join "base"."cp_student" sr on d."reporter_no" = sr."student_no"'
            || ' join "base"."cp_student" st on d."target_no" = st."student_no"'
            || ' where ' || condition_sql
            || ' order by case d."dispute_status" when ''PENDING'' then 1 else 2 end, d."created_at" desc';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
/

-- ============================================================
-- 6. carpool.pkg_cp_credit_log (信用分变动流水 - JOIN 姓名与当前分)
-- ============================================================
CREATE OR REPLACE PACKAGE "carpool"."pkg_cp_credit_log" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := 'cp_credit_log';
    PK_COLUMN_NAME VARCHAR := 'id';
end;
/

CREATE OR REPLACE PACKAGE BODY "carpool"."pkg_cp_credit_log" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        v_code varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        v_code := COALESCE(NULLIF(jsonData->>'logCode',''), 'LG' || to_char(CURRENT_TIMESTAMP,'YYYYMMDDHH24MISS') || substr(lower(sys_guid()),1,4));
        _data := jsonData::jsonb || jsonb_build_object(
            'id', id,
            'moduleCode', COALESCE(NULLIF(jsonData->>'moduleCode',''), 'carpool'),
            'deptId', COALESCE(NULLIF(jsonData->>'deptId',''), '0'),
            'logCode', v_code
        );
        call kesplus_platform.crud.save('carpool', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del('carpool', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        call kesplus_platform.crud.update('carpool', TB_NAME, PK_COLUMN_NAME, jsonData);
        return get_by_id(jsonData->>'id');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id('carpool', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := "kesplus_platform"."utils".sql_camel_select_date_format('carpool', TB_NAME);
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, '[]'::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := '1=1';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>'pageIndex')::int, 1);
            v_page_size  := COALESCE((jsonData->>'pageSize')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'studentNo') then
                condition_sql := condition_sql || ' and l."student_no" like ' || quote_literal('%' || (jsonData->>'studentNo') || '%');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>'reason') then
                condition_sql := condition_sql || ' and l."reason" like ' || quote_literal('%' || (jsonData->>'reason') || '%');
            end if;
        end if;
        execute_sql := 'select l."id" as "id", l."dept_id" as "deptId", l."module_code" as "moduleCode",'
            || ' l."log_code" as "logCode", l."student_no" as "studentNo",'
            || ' s."student_name" as "studentName", s."credit_score" as "currentCredit",'
            || ' l."delta" as "delta", l."reason" as "reason", l."dispute_code" as "disputeCode",'
            || ' to_char(l."created_at", ''YYYY-MM-DD HH24:MI'') as "createdAt"'
            || ' from "carpool"."cp_credit_log" l'
            || ' join "base"."cp_student" s on l."student_no" = s."student_no"'
            || ' where ' || condition_sql
            || ' order by l."created_at" desc';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
/
