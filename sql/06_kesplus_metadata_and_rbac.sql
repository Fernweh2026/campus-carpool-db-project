-- ============================================================
-- 《校园高频拼车与信用履约系统》 - KES Plus 元数据注册、RESTful 接口、菜单与 RBAC/RLS
-- 由 Python 脚本确定性生成，支持幂等重跑（先清理本应用 carpoolweb 业务注册项）
-- ============================================================

BEGIN;

-- 0. 清理旧的业务元数据注册（不影响系统管理与平台表）
DELETE FROM "base"."kesplus_module_role_policy";
DELETE FROM "base"."kesplus_module_policy_db";
DELETE FROM "base"."kesplus_module_policy";
DELETE FROM "base"."kesplus_module_role_permission";
DELETE FROM "base"."kesplus_module_role";
DELETE FROM "base"."kesplus_module_restful_permission";
DELETE FROM "base"."kesplus_module_restful";
DELETE FROM "base"."kesplus_module_permission";
DELETE FROM "base"."kesplus_module_menu";
DELETE FROM "base"."kes_functions";
DELETE FROM "base"."kes_packages";
DELETE FROM "base"."kes_tables";
DELETE FROM "carpool"."kesplus_module_role_policy";
DELETE FROM "carpool"."kesplus_module_policy_db";
DELETE FROM "carpool"."kesplus_module_policy";
DELETE FROM "carpool"."kesplus_module_role_permission";
DELETE FROM "carpool"."kesplus_module_role";
DELETE FROM "carpool"."kesplus_module_restful_permission";
DELETE FROM "carpool"."kesplus_module_restful";
DELETE FROM "carpool"."kesplus_module_permission";
DELETE FROM "carpool"."kesplus_module_menu";
DELETE FROM "carpool"."kes_functions";
DELETE FROM "carpool"."kes_packages";
DELETE FROM "carpool"."kes_tables";

-- 1. 注册 6 张业务表与 2 个视图 (kes_tables -> 触发器自动授权)
INSERT INTO "base"."kes_tables" ("id","module_id","app_id","tenant_id","name","owner_name","schema_name","directory_code","category","obj_type","parent_id","comments","label","create_time","update_time","create_by","sort_num","generated") VALUES ('2f56fbc48ef6fc70518d664553e72b13','3d5d9b442e3f4e1eafac1343054b0b20','41d366c3ffe4414bb45f474940830af2','0','cp_student','system','base','table',1,'obj','1','学生信用档案','学生信用档案',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b',1,1);
INSERT INTO "base"."kes_tables" ("id","module_id","app_id","tenant_id","name","owner_name","schema_name","directory_code","category","obj_type","parent_id","comments","label","create_time","update_time","create_by","sort_num","generated") VALUES ('5f681ee29e8a1090e385e820a32c82eb','3d5d9b442e3f4e1eafac1343054b0b20','41d366c3ffe4414bb45f474940830af2','0','cp_location','system','base','table',1,'obj','1','高频集散点字典','高频集散点字典',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b',2,1);
INSERT INTO "carpool"."kes_tables" ("id","module_id","app_id","tenant_id","name","owner_name","schema_name","directory_code","category","obj_type","parent_id","comments","label","create_time","update_time","create_by","sort_num","generated") VALUES ('f43c82a3ed642af9e0a427b3119105bd','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','0','cp_trip','system','carpool','table',1,'obj','1','拼车行程表','拼车行程表',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b',1,1);
INSERT INTO "carpool"."kes_tables" ("id","module_id","app_id","tenant_id","name","owner_name","schema_name","directory_code","category","obj_type","parent_id","comments","label","create_time","update_time","create_by","sort_num","generated") VALUES ('5922879e3aeb610371a38024721c5d75','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','0','cp_booking','system','carpool','table',1,'obj','1','占座订单表','占座订单表',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b',2,1);
INSERT INTO "carpool"."kes_tables" ("id","module_id","app_id","tenant_id","name","owner_name","schema_name","directory_code","category","obj_type","parent_id","comments","label","create_time","update_time","create_by","sort_num","generated") VALUES ('9ae8d70f7efd21c251146817919313a3','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','0','cp_dispute','system','carpool','table',1,'obj','1','违约申诉仲裁表','违约申诉仲裁表',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b',3,1);
INSERT INTO "carpool"."kes_tables" ("id","module_id","app_id","tenant_id","name","owner_name","schema_name","directory_code","category","obj_type","parent_id","comments","label","create_time","update_time","create_by","sort_num","generated") VALUES ('ba024715fa2d6612b39400fb14cd38e2','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','0','cp_credit_log','system','carpool','table',1,'obj','1','信用变动流水表','信用变动流水表',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b',4,1);
INSERT INTO "carpool"."kes_tables" ("id","module_id","app_id","tenant_id","name","owner_name","schema_name","directory_code","category","obj_type","parent_id","comments","label","create_time","update_time","create_by","sort_num","generated") VALUES ('4d5d95d8e46072da563721055041bbb7','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','0','v_trip_hall','system','carpool','view',2,'obj','2','拼车大厅综合视图','拼车大厅综合视图',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b',1,1);
INSERT INTO "carpool"."kes_tables" ("id","module_id","app_id","tenant_id","name","owner_name","schema_name","directory_code","category","obj_type","parent_id","comments","label","create_time","update_time","create_by","sort_num","generated") VALUES ('2dd94177bec410b9d765bdaa023fa3bf','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','0','v_route_stats','system','carpool','view',2,'obj','2','热门路线与时段统计视图','热门路线与时段统计视图',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b',2,1);

-- 2. 注册 6 个 PL/SQL 业务包 (kes_packages -> 触发器自动授权)
INSERT INTO "base"."kes_packages" ("id","parent_id","module_id","app_id","schema_name","authid_name","name","header_content","body_content","remark","create_time","update_time","create_by","tenant_id","obj_type","sort_num") VALUES ('79a9441d194f7ad7d2a84e7b4d6af079','5','3d5d9b442e3f4e1eafac1343054b0b20','41d366c3ffe4414bb45f474940830af2','base','current_user','pkg_cp_student','CREATE OR REPLACE PACKAGE "base"."pkg_cp_student" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := ''cp_student'';
    PK_COLUMN_NAME VARCHAR := ''id'';
    CONDITIONS JSON := ''[{"blurry":"student_no","queryType":"Like","keyName":"studentNo"},{"blurry":"student_name","queryType":"Like","keyName":"studentName"},{"blurry":"account_status","queryType":"=","keyName":"accountStatus"}]''::JSON;
end;
','CREATE OR REPLACE PACKAGE BODY "base"."pkg_cp_student" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        moduleCode$ varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        moduleCode$ := COALESCE(NULLIF(jsonData->>''moduleCode'',''''), ''base'');
        _data := jsonData::jsonb || jsonb_build_object(
            ''id'', id,
            ''moduleCode'', moduleCode$,
            ''deptId'', COALESCE(NULLIF(jsonData->>''deptId'',''''), ''0''),
            ''creditScore'', COALESCE((jsonData->>''creditScore'')::int, 100),
            ''accountStatus'', COALESCE(NULLIF(jsonData->>''accountStatus'',''''), ''NORMAL'')
        );
        call kesplus_platform.crud.save(''base'', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del(''base'', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    declare
        _data jsonb;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        _data := jsonData::jsonb;
        call kesplus_platform.crud.update(''base'', TB_NAME, PK_COLUMN_NAME, _data::json);
        return get_by_id(_data->>''id'');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id(''base'', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        condition_sql varchar;
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := "kesplus_platform"."utils".sql_camel_select_date_format(''base'', TB_NAME);
        if jsonData is not null then
            condition_sql := kesplus_platform.search_model.getConditionSql(jsonData, CONDITIONS);
            if "kesplus_platform"."utils".str_is_not_empty(condition_sql) then
                execute_sql := format(''%s where %s'', execute_sql, condition_sql);
            end if;
        end if;
        execute_sql := execute_sql || '' order by "student_no" asc'';
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, ''[]''::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := ''1=1'';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>''pageIndex'')::int, 1);
            v_page_size  := COALESCE((jsonData->>''pageSize'')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''studentNo'') then
                condition_sql := condition_sql || '' and "student_no" like '' || quote_literal(''%'' || (jsonData->>''studentNo'') || ''%'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''studentName'') then
                condition_sql := condition_sql || '' and "student_name" like '' || quote_literal(''%'' || (jsonData->>''studentName'') || ''%'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''accountStatus'') then
                condition_sql := condition_sql || '' and "account_status" = '' || quote_literal(jsonData->>''accountStatus'');
            end if;
        end if;
        execute_sql := ''select "id" as "id","dept_id" as "deptId","module_code" as "moduleCode",''
            || ''"student_no" as "studentNo","student_name" as "studentName","phone" as "phone",''
            || ''"college" as "college","credit_score" as "creditScore","account_status" as "accountStatus",''
            || ''to_char("created_at", ''''YYYY-MM-DD HH24:MI'''') as "createdAt"''
            || '' from "base"."cp_student" where '' || condition_sql || '' order by "credit_score" desc, "student_no" asc'';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
','学生信用档案业务包',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj',1);
INSERT INTO "base"."kes_packages" ("id","parent_id","module_id","app_id","schema_name","authid_name","name","header_content","body_content","remark","create_time","update_time","create_by","tenant_id","obj_type","sort_num") VALUES ('69b8b8825176e2e219bfaaa3897a2c4a','5','3d5d9b442e3f4e1eafac1343054b0b20','41d366c3ffe4414bb45f474940830af2','base','current_user','pkg_cp_location','CREATE OR REPLACE PACKAGE "base"."pkg_cp_location" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := ''cp_location'';
    PK_COLUMN_NAME VARCHAR := ''id'';
    CONDITIONS JSON := ''[{"blurry":"loc_code","queryType":"Like","keyName":"locCode"},{"blurry":"loc_name","queryType":"Like","keyName":"locName"},{"blurry":"zone_type","queryType":"=","keyName":"zoneType"},{"blurry":"is_active","queryType":"=","keyName":"isActive"}]''::JSON;
end;
','CREATE OR REPLACE PACKAGE BODY "base"."pkg_cp_location" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        moduleCode$ varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        moduleCode$ := COALESCE(NULLIF(jsonData->>''moduleCode'',''''), ''base'');
        _data := jsonData::jsonb || jsonb_build_object(
            ''id'', id,
            ''moduleCode'', moduleCode$,
            ''deptId'', COALESCE(NULLIF(jsonData->>''deptId'',''''), ''0''),
            ''isActive'', COALESCE(NULLIF(jsonData->>''isActive'',''''), ''1'')
        );
        call kesplus_platform.crud.save(''base'', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del(''base'', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        call kesplus_platform.crud.update(''base'', TB_NAME, PK_COLUMN_NAME, jsonData);
        return get_by_id(jsonData->>''id'');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id(''base'', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        condition_sql varchar := ''1=1'';
        execute_sql varchar;
        result_json json;
    begin
        if jsonData is not null then
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''isActive'') then
                condition_sql := condition_sql || '' and "is_active" = '' || quote_literal(jsonData->>''isActive'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''zoneType'') then
                condition_sql := condition_sql || '' and "zone_type" = '' || quote_literal(jsonData->>''zoneType'');
            end if;
        else
            condition_sql := ''"is_active" = ''''1'''''';
        end if;
        execute_sql := ''select "id" as "id","loc_code" as "locCode","loc_name" as "locName",''
            || ''"zone_type" as "zoneType","is_active" as "isActive"''
            || '' from "base"."cp_location" where '' || condition_sql || '' order by "zone_type", "loc_code"'';
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, ''[]''::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := ''1=1'';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>''pageIndex'')::int, 1);
            v_page_size  := COALESCE((jsonData->>''pageSize'')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''locCode'') then
                condition_sql := condition_sql || '' and "loc_code" like '' || quote_literal(''%'' || (jsonData->>''locCode'') || ''%'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''locName'') then
                condition_sql := condition_sql || '' and "loc_name" like '' || quote_literal(''%'' || (jsonData->>''locName'') || ''%'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''zoneType'') then
                condition_sql := condition_sql || '' and "zone_type" = '' || quote_literal(jsonData->>''zoneType'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''isActive'') then
                condition_sql := condition_sql || '' and "is_active" = '' || quote_literal(jsonData->>''isActive'');
            end if;
        end if;
        execute_sql := ''select "id" as "id","dept_id" as "deptId","module_code" as "moduleCode",''
            || ''"loc_code" as "locCode","loc_name" as "locName","zone_type" as "zoneType",''
            || ''"is_active" as "isActive", to_char("created_at", ''''YYYY-MM-DD HH24:MI'''') as "createdAt"''
            || '' from "base"."cp_location" where '' || condition_sql || '' order by "zone_type", "loc_code"'';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
','集散点字典业务包',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj',2);
INSERT INTO "carpool"."kes_packages" ("id","parent_id","module_id","app_id","schema_name","authid_name","name","header_content","body_content","remark","create_time","update_time","create_by","tenant_id","obj_type","sort_num") VALUES ('cfb14bdf374709cbbbfdf43635d98800','5','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','carpool','current_user','pkg_cp_trip','CREATE OR REPLACE PACKAGE "carpool"."pkg_cp_trip" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := ''cp_trip'';
    PK_COLUMN_NAME VARCHAR := ''id'';
end;
','CREATE OR REPLACE PACKAGE BODY "carpool"."pkg_cp_trip" AS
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
        v_total := COALESCE((jsonData->>''totalSeats'')::int, 4);
        v_remain := COALESCE((jsonData->>''remainSeats'')::int, GREATEST(v_total - 1, 0));
        v_trip_code := COALESCE(NULLIF(jsonData->>''tripCode'',''''), ''TR'' || to_char(CURRENT_TIMESTAMP,''YYYYMMDDHH24MISS'') || substr(lower(sys_guid()),1,4));
        _data := jsonData::jsonb || jsonb_build_object(
            ''id'', id,
            ''moduleCode'', COALESCE(NULLIF(jsonData->>''moduleCode'',''''), ''carpool''),
            ''deptId'', COALESCE(NULLIF(jsonData->>''deptId'',''''), ''0''),
            ''tripCode'', v_trip_code,
            ''remainSeats'', v_remain,
            ''tripStatus'', COALESCE(NULLIF(jsonData->>''tripStatus'',''''), ''OPEN'')
        );
        call kesplus_platform.crud.save(''carpool'', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del(''carpool'', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        call kesplus_platform.crud.update(''carpool'', TB_NAME, PK_COLUMN_NAME, jsonData);
        return get_by_id(jsonData->>''id'');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id(''carpool'', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := ''select t."id" as "id", t."trip_code" as "tripCode",''
            || '' l1."loc_name" || '''' → '''' || l2."loc_name" || '''' ('''' || t."trip_code" || '''')'''' as "tripLabel",''
            || '' t."trip_status" as "tripStatus", t."remain_seats" as "remainSeats"''
            || '' from "carpool"."cp_trip" t''
            || '' join "base"."cp_location" l1 on t."start_loc_code" = l1."loc_code"''
            || '' join "base"."cp_location" l2 on t."dest_loc_code" = l2."loc_code"''
            || '' order by t."depart_time" desc'';
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, ''[]''::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := ''1=1'';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>''pageIndex'')::int, 1);
            v_page_size  := COALESCE((jsonData->>''pageSize'')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''startLocCode'') then
                condition_sql := condition_sql || '' and t."start_loc_code" = '' || quote_literal(jsonData->>''startLocCode'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''destLocCode'') then
                condition_sql := condition_sql || '' and t."dest_loc_code" = '' || quote_literal(jsonData->>''destLocCode'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''tripStatus'') then
                condition_sql := condition_sql || '' and t."trip_status" = '' || quote_literal(jsonData->>''tripStatus'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''creatorNo'') then
                condition_sql := condition_sql || '' and t."creator_no" = '' || quote_literal(jsonData->>''creatorNo'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''remark'') then
                condition_sql := condition_sql || '' and (coalesce(t."remark",'''''''') like '' || quote_literal(''%'' || (jsonData->>''remark'') || ''%'')
                    || '' or l2."loc_name" like '' || quote_literal(''%'' || (jsonData->>''remark'') || ''%'')
                    || '' or t."trip_code" like '' || quote_literal(''%'' || (jsonData->>''remark'') || ''%'') || '')'';
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''departTimeStart'') then
                condition_sql := condition_sql || '' and t."depart_time" >= '' || quote_literal(jsonData->>''departTimeStart'') || ''::timestamp'';
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''departTimeEnd'') then
                condition_sql := condition_sql || '' and t."depart_time" <= '' || quote_literal(jsonData->>''departTimeEnd'') || ''::timestamp'';
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''avgPriceMin'') then
                condition_sql := condition_sql || '' and "carpool"."fn_calc_avg_price_num"(t."trip_code") >= '' || ((jsonData->>''avgPriceMin'')::numeric)::text;
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''avgPriceMax'') then
                condition_sql := condition_sql || '' and "carpool"."fn_calc_avg_price_num"(t."trip_code") <= '' || ((jsonData->>''avgPriceMax'')::numeric)::text;
            end if;
        end if;
        execute_sql := ''select t."id" as "id", t."dept_id" as "deptId", t."module_code" as "moduleCode",''
            || '' t."trip_code" as "tripCode", t."creator_no" as "creatorNo",''
            || '' s."student_name" as "creatorName", s."credit_score" as "creatorCredit",''
            || '' t."start_loc_code" as "startLocCode", l1."loc_name" as "startLocName",''
            || '' t."dest_loc_code" as "destLocCode", l2."loc_name" as "destLocName",''
            || '' to_char(t."depart_time", ''''YYYY-MM-DD HH24:MI'''') as "departTime",''
            || '' t."total_seats" as "totalSeats", t."remain_seats" as "remainSeats",''
            || '' (t."total_seats" - t."remain_seats") as "occupiedSeats",''
            || '' t."est_total_fee" as "estTotalFee",''
            || '' "carpool"."fn_calc_avg_price_num"(t."trip_code") as "avgPrice",''
            || '' t."trip_status" as "tripStatus", t."remark" as "remark",''
            || '' to_char(t."created_at", ''''YYYY-MM-DD HH24:MI'''') as "createdAt"''
            || '' from "carpool"."cp_trip" t''
            || '' join "base"."cp_location" l1 on t."start_loc_code" = l1."loc_code"''
            || '' join "base"."cp_location" l2 on t."dest_loc_code" = l2."loc_code"''
            || '' join "base"."cp_student" s on t."creator_no" = s."student_no"''
            || '' where '' || condition_sql
            || '' order by case t."trip_status" when ''''OPEN'''' then 1 when ''''FULL'''' then 2 when ''''COMPLETED'''' then 3 else 4 end, t."depart_time" asc'';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
','拼车行程大厅业务包',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj',1);
INSERT INTO "carpool"."kes_packages" ("id","parent_id","module_id","app_id","schema_name","authid_name","name","header_content","body_content","remark","create_time","update_time","create_by","tenant_id","obj_type","sort_num") VALUES ('ac920c6f1ee874f112151779410fec86','5','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','carpool','current_user','pkg_cp_booking','CREATE OR REPLACE PACKAGE "carpool"."pkg_cp_booking" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := ''cp_booking'';
    PK_COLUMN_NAME VARCHAR := ''id'';
end;
','CREATE OR REPLACE PACKAGE BODY "carpool"."pkg_cp_booking" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        v_code varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        v_code := COALESCE(NULLIF(jsonData->>''bookingCode'',''''), ''BK'' || to_char(CURRENT_TIMESTAMP,''YYYYMMDDHH24MISS'') || substr(lower(sys_guid()),1,4));
        _data := jsonData::jsonb || jsonb_build_object(
            ''id'', id,
            ''moduleCode'', COALESCE(NULLIF(jsonData->>''moduleCode'',''''), ''carpool''),
            ''deptId'', COALESCE(NULLIF(jsonData->>''deptId'',''''), ''0''),
            ''bookingCode'', v_code,
            ''seatCount'', COALESCE((jsonData->>''seatCount'')::int, 1),
            ''bookingStatus'', COALESCE(NULLIF(jsonData->>''bookingStatus'',''''), ''CONFIRMED'')
        );
        call kesplus_platform.crud.save(''carpool'', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del(''carpool'', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        call kesplus_platform.crud.update(''carpool'', TB_NAME, PK_COLUMN_NAME, jsonData);
        return get_by_id(jsonData->>''id'');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id(''carpool'', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := "kesplus_platform"."utils".sql_camel_select_date_format(''carpool'', TB_NAME);
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, ''[]''::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := ''1=1'';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>''pageIndex'')::int, 1);
            v_page_size  := COALESCE((jsonData->>''pageSize'')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''tripCode'') then
                condition_sql := condition_sql || '' and b."trip_code" like '' || quote_literal(''%'' || (jsonData->>''tripCode'') || ''%'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''passengerNo'') then
                condition_sql := condition_sql || '' and b."passenger_no" like '' || quote_literal(''%'' || (jsonData->>''passengerNo'') || ''%'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''bookingStatus'') then
                condition_sql := condition_sql || '' and b."booking_status" = '' || quote_literal(jsonData->>''bookingStatus'');
            end if;
        end if;
        execute_sql := ''select b."id" as "id", b."dept_id" as "deptId", b."module_code" as "moduleCode",''
            || '' b."booking_code" as "bookingCode", b."trip_code" as "tripCode",''
            || '' b."passenger_no" as "passengerNo", s."student_name" as "passengerName",''
            || '' l1."loc_name" as "startLocName", l2."loc_name" as "destLocName",''
            || '' to_char(t."depart_time", ''''YYYY-MM-DD HH24:MI'''') as "departTime",''
            || '' t."trip_status" as "tripStatus", b."seat_count" as "seatCount",''
            || '' b."booking_status" as "bookingStatus",''
            || '' to_char(b."joined_at", ''''YYYY-MM-DD HH24:MI'''') as "joinedAt"''
            || '' from "carpool"."cp_booking" b''
            || '' join "carpool"."cp_trip" t on b."trip_code" = t."trip_code"''
            || '' join "base"."cp_location" l1 on t."start_loc_code" = l1."loc_code"''
            || '' join "base"."cp_location" l2 on t."dest_loc_code" = l2."loc_code"''
            || '' join "base"."cp_student" s on b."passenger_no" = s."student_no"''
            || '' where '' || condition_sql
            || '' order by b."joined_at" desc'';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
','占座订单业务包',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj',2);
INSERT INTO "carpool"."kes_packages" ("id","parent_id","module_id","app_id","schema_name","authid_name","name","header_content","body_content","remark","create_time","update_time","create_by","tenant_id","obj_type","sort_num") VALUES ('320e11ccbd3df2283c662b678040f80f','5','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','carpool','current_user','pkg_cp_dispute','CREATE OR REPLACE PACKAGE "carpool"."pkg_cp_dispute" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := ''cp_dispute'';
    PK_COLUMN_NAME VARCHAR := ''id'';
end;
','CREATE OR REPLACE PACKAGE BODY "carpool"."pkg_cp_dispute" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        v_code varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        v_code := COALESCE(NULLIF(jsonData->>''disputeCode'',''''), ''DP'' || to_char(CURRENT_TIMESTAMP,''YYYYMMDDHH24MISS'') || substr(lower(sys_guid()),1,4));
        _data := jsonData::jsonb || jsonb_build_object(
            ''id'', id,
            ''moduleCode'', COALESCE(NULLIF(jsonData->>''moduleCode'',''''), ''carpool''),
            ''deptId'', COALESCE(NULLIF(jsonData->>''deptId'',''''), ''0''),
            ''disputeCode'', v_code,
            ''disputeStatus'', COALESCE(NULLIF(jsonData->>''disputeStatus'',''''), ''PENDING'')
        );
        call kesplus_platform.crud.save(''carpool'', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del(''carpool'', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    declare
        _data jsonb;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        _data := jsonData::jsonb;
        if (_data->>''disputeStatus'') in (''APPROVED'',''REJECTED'') and "kesplus_platform"."utils".str_is_blank(_data->>''handledAt'') then
            _data := _data || jsonb_build_object(''handledAt'', to_char(CURRENT_TIMESTAMP, ''YYYY-MM-DD HH24:MI:SS''));
        end if;
        call kesplus_platform.crud.update(''carpool'', TB_NAME, PK_COLUMN_NAME, _data::json);
        return get_by_id(_data->>''id'');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id(''carpool'', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := "kesplus_platform"."utils".sql_camel_select_date_format(''carpool'', TB_NAME);
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, ''[]''::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := ''1=1'';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>''pageIndex'')::int, 1);
            v_page_size  := COALESCE((jsonData->>''pageSize'')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''tripCode'') then
                condition_sql := condition_sql || '' and d."trip_code" like '' || quote_literal(''%'' || (jsonData->>''tripCode'') || ''%'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''disputeStatus'') then
                condition_sql := condition_sql || '' and d."dispute_status" = '' || quote_literal(jsonData->>''disputeStatus'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''reason'') then
                condition_sql := condition_sql || '' and d."reason" like '' || quote_literal(''%'' || (jsonData->>''reason'') || ''%'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''targetNo'') then
                condition_sql := condition_sql || '' and d."target_no" like '' || quote_literal(''%'' || (jsonData->>''targetNo'') || ''%'');
            end if;
        end if;
        execute_sql := ''select d."id" as "id", d."dept_id" as "deptId", d."module_code" as "moduleCode",''
            || '' d."dispute_code" as "disputeCode", d."trip_code" as "tripCode",''
            || '' d."reporter_no" as "reporterNo", sr."student_name" as "reporterName",''
            || '' d."target_no" as "targetNo", st."student_name" as "targetName", st."credit_score" as "targetCredit",''
            || '' d."reason" as "reason", d."dispute_status" as "disputeStatus",''
            || '' d."admin_note" as "adminNote",''
            || '' to_char(d."handled_at", ''''YYYY-MM-DD HH24:MI'''') as "handledAt",''
            || '' to_char(d."created_at", ''''YYYY-MM-DD HH24:MI'''') as "createdAt"''
            || '' from "carpool"."cp_dispute" d''
            || '' join "base"."cp_student" sr on d."reporter_no" = sr."student_no"''
            || '' join "base"."cp_student" st on d."target_no" = st."student_no"''
            || '' where '' || condition_sql
            || '' order by case d."dispute_status" when ''''PENDING'''' then 1 else 2 end, d."created_at" desc'';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
','违约申诉仲裁业务包',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj',3);
INSERT INTO "carpool"."kes_packages" ("id","parent_id","module_id","app_id","schema_name","authid_name","name","header_content","body_content","remark","create_time","update_time","create_by","tenant_id","obj_type","sort_num") VALUES ('44d1483e1ae93424f2bac2642f151d3a','5','881bf3a9ef464d4e833cb667f4ead97f','41d366c3ffe4414bb45f474940830af2','carpool','current_user','pkg_cp_credit_log','CREATE OR REPLACE PACKAGE "carpool"."pkg_cp_credit_log" authid current_user AS
    function add(jsonData json) return json;
    procedure del(ids varchar);
    function update(jsonData json) return json;
    function get_by_id(id_ varchar) return json;
    function list(jsonData json) return json;
    function page(jsonData json) return json;
    TB_NAME VARCHAR := ''cp_credit_log'';
    PK_COLUMN_NAME VARCHAR := ''id'';
end;
','CREATE OR REPLACE PACKAGE BODY "carpool"."pkg_cp_credit_log" AS
    function add(jsonData json) return json as
    declare
        _data jsonb;
        id varchar := lower(sys_guid());
        v_code varchar;
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        v_code := COALESCE(NULLIF(jsonData->>''logCode'',''''), ''LG'' || to_char(CURRENT_TIMESTAMP,''YYYYMMDDHH24MISS'') || substr(lower(sys_guid()),1,4));
        _data := jsonData::jsonb || jsonb_build_object(
            ''id'', id,
            ''moduleCode'', COALESCE(NULLIF(jsonData->>''moduleCode'',''''), ''carpool''),
            ''deptId'', COALESCE(NULLIF(jsonData->>''deptId'',''''), ''0''),
            ''logCode'', v_code
        );
        call kesplus_platform.crud.save(''carpool'', TB_NAME, _data);
        return get_by_id(id);
    end;

    procedure del(ids varchar) as
    begin
        if ids is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_SELECT_DELETE_DATA);
        end if;
        call kesplus_platform.crud.del(''carpool'', TB_NAME, PK_COLUMN_NAME, ids);
    end;

    function update(jsonData json) return json as
    begin
        if jsonData is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_PLEASE_INPUT_DATA);
        end if;
        call kesplus_platform.crud.update(''carpool'', TB_NAME, PK_COLUMN_NAME, jsonData);
        return get_by_id(jsonData->>''id'');
    end;

    function get_by_id(id_ varchar) returns json as
    begin
        if id_ is null then
            "kesplus_platform".exception("kesplus_platform".error_code.KESPLUS_PLATFORM_PACKAGE_QUERY_PARAM_NOT_EMPTY);
        end if;
        return kesplus_platform.crud.get_by_id(''carpool'', TB_NAME, PK_COLUMN_NAME, id_);
    exception when no_data_found then
        return null;
    end;

    function list(jsonData json) returns json as
    declare
        execute_sql varchar;
        result_json json;
    begin
        execute_sql := "kesplus_platform"."utils".sql_camel_select_date_format(''carpool'', TB_NAME);
        execute kesplus_platform.json.array_sql(execute_sql) into result_json;
        return COALESCE(result_json, ''[]''::json);
    end;

    function page(jsonData json) returns json as
    declare
        condition_sql varchar := ''1=1'';
        execute_sql text;
        result_json json;
        v_page_index int := 1;
        v_page_size int := 10;
    begin
        if jsonData is not null then
            v_page_index := COALESCE((jsonData->>''pageIndex'')::int, 1);
            v_page_size  := COALESCE((jsonData->>''pageSize'')::int, 10);
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''studentNo'') then
                condition_sql := condition_sql || '' and l."student_no" like '' || quote_literal(''%'' || (jsonData->>''studentNo'') || ''%'');
            end if;
            if "kesplus_platform"."utils".str_is_not_empty(jsonData->>''reason'') then
                condition_sql := condition_sql || '' and l."reason" like '' || quote_literal(''%'' || (jsonData->>''reason'') || ''%'');
            end if;
        end if;
        execute_sql := ''select l."id" as "id", l."dept_id" as "deptId", l."module_code" as "moduleCode",''
            || '' l."log_code" as "logCode", l."student_no" as "studentNo",''
            || '' s."student_name" as "studentName", s."credit_score" as "currentCredit",''
            || '' l."delta" as "delta", l."reason" as "reason", l."dispute_code" as "disputeCode",''
            || '' to_char(l."created_at", ''''YYYY-MM-DD HH24:MI'''') as "createdAt"''
            || '' from "carpool"."cp_credit_log" l''
            || '' join "base"."cp_student" s on l."student_no" = s."student_no"''
            || '' where '' || condition_sql
            || '' order by l."created_at" desc'';
        select kesplus_platform.page.list(execute_sql, v_page_index, v_page_size) into result_json;
        return result_json;
    end;
end;
','信用变动流水业务包',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj',4);

-- 3. 注册函数与存储过程 (kes_functions -> 触发器自动授权)
INSERT INTO "carpool"."kes_functions" ("id","category","directory_code","name","schema_name","return_type","owner_name","parameters","app_id","module_id","parent_id","content","create_time","update_time","is_rest","tenant_id","auth_status","remark","create_by","obj_type","sort_num") VALUES ('311c04af98df50899e0910d5dc349f7a',3,'functions','fn_calc_avg_price_num','carpool','numeric','system','[{"paramName": "p_trip_code", "dataType": "varchar", "paramType": "IN"}]'::json,'41d366c3ffe4414bb45f474940830af2','881bf3a9ef464d4e833cb667f4ead97f','3','',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,0,'0',0,'计算单车次实时人均费用','d3be6f8f88f24a8b8938a8bff84cbf5b','obj',1);
INSERT INTO "carpool"."kes_functions" ("id","category","directory_code","name","schema_name","return_type","owner_name","parameters","app_id","module_id","parent_id","content","create_time","update_time","is_rest","tenant_id","auth_status","remark","create_by","obj_type","sort_num") VALUES ('78d639ddbf06a6cd939bc9c78499b294',3,'functions','fn_calc_join_preview','carpool','jsonb','system','[{"paramName": "p_trip_code", "dataType": "varchar", "paramType": "IN"}]'::json,'41d366c3ffe4414bb45f474940830af2','881bf3a9ef464d4e833cb667f4ead97f','3','',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,0,'0',0,'拼车加入前实时算价预览(JSONB)','d3be6f8f88f24a8b8938a8bff84cbf5b','obj',2);
INSERT INTO "carpool"."kes_functions" ("id","category","directory_code","name","schema_name","return_type","owner_name","parameters","app_id","module_id","parent_id","content","create_time","update_time","is_rest","tenant_id","auth_status","remark","create_by","obj_type","sort_num") VALUES ('4d6241a51eb6f00e50f3338f129b27df',3,'functions','fn_quick_join_trip','carpool','jsonb','system','[{"paramName": "p_payload", "dataType": "jsonb", "paramType": "IN"}]'::json,'41d366c3ffe4414bb45f474940830af2','881bf3a9ef464d4e833cb667f4ead97f','3','',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,0,'0',0,'快捷占座事务入口(JSONB)','d3be6f8f88f24a8b8938a8bff84cbf5b','obj',3);
INSERT INTO "carpool"."kes_functions" ("id","category","directory_code","name","schema_name","return_type","owner_name","parameters","app_id","module_id","parent_id","content","create_time","update_time","is_rest","tenant_id","auth_status","remark","create_by","obj_type","sort_num") VALUES ('112317c15f1c014642470bdb0d588813',3,'functions','fn_get_dashboard_stats','carpool','jsonb','system','[]'::json,'41d366c3ffe4414bb45f474940830af2','881bf3a9ef464d4e833cb667f4ead97f','3','',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,0,'0',0,'实时拼车看板聚合统计(JSONB)','d3be6f8f88f24a8b8938a8bff84cbf5b','obj',4);
INSERT INTO "carpool"."kes_functions" ("id","category","directory_code","name","schema_name","return_type","owner_name","parameters","app_id","module_id","parent_id","content","create_time","update_time","is_rest","tenant_id","auth_status","remark","create_by","obj_type","sort_num") VALUES ('a85cc135d6ac24bdba8d73c87ec9f588',3,'functions','fn_run_close_expired','carpool','jsonb','system','[]'::json,'41d366c3ffe4414bb45f474940830af2','881bf3a9ef464d4e833cb667f4ead97f','3','',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,0,'0',0,'调用存储过程清理过期车次(JSONB)','d3be6f8f88f24a8b8938a8bff84cbf5b','obj',5);
INSERT INTO "carpool"."kes_functions" ("id","category","directory_code","name","schema_name","return_type","owner_name","parameters","app_id","module_id","parent_id","content","create_time","update_time","is_rest","tenant_id","auth_status","remark","create_by","obj_type","sort_num") VALUES ('6f5eaad1b5794f603247b1adfba69bea',3,'functions','fn_get_student_profile','carpool','jsonb','system','[{"paramName": "p_student_no", "dataType": "varchar", "paramType": "IN"}]'::json,'41d366c3ffe4414bb45f474940830af2','881bf3a9ef464d4e833cb667f4ead97f','3','',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,0,'0',0,'查询欢迎页个人信用与行程统计(JSONB)','d3be6f8f88f24a8b8938a8bff84cbf5b','obj',6);
INSERT INTO "carpool"."kes_functions" ("id","category","directory_code","name","schema_name","return_type","owner_name","parameters","app_id","module_id","parent_id","content","create_time","update_time","is_rest","tenant_id","auth_status","remark","create_by","obj_type","sort_num") VALUES ('8955716647605542b33ba6600113749e',4,'procedures','sp_close_expired_trips','carpool','','system','[{"paramName": "p_closed_count", "dataType": "integer", "paramType": "OUT"}]'::json,'41d366c3ffe4414bb45f474940830af2','881bf3a9ef464d4e833cb667f4ead97f','4','',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,0,'0',0,'批量归档过期拼车行程存储过程','d3be6f8f88f24a8b8938a8bff84cbf5b','obj',1);

-- 4. 注册业务菜单 (kesplus_module_menu -> 自动同步到 kesplus_base_menu 和权限点目录)
INSERT INTO "base"."kesplus_module_menu" ("id","code","title","icon","classify","url","outer_link","component","hidden_flag","enabled","create_by","create_time","update_time","tenant_id","module_id","dept_id","parent_id","obj_type","sort_num") VALUES ('4e2af3f0c342da1709f6a08074c52ea6','menu_cp_student','学生信用档案','User',0,'/base/cp-student',false,'/src/views/base/cp-student/index.vue',false,1,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20','0','13','obj',1);
INSERT INTO "base"."kesplus_module_menu" ("id","code","title","icon","classify","url","outer_link","component","hidden_flag","enabled","create_by","create_time","update_time","tenant_id","module_id","dept_id","parent_id","obj_type","sort_num") VALUES ('7c52d100cf926a6cb4eebf40534d3165','menu_cp_location','高频集散点维护','Location',0,'/base/cp-location',false,'/src/views/base/cp-location/index.vue',false,1,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20','0','13','obj',2);
INSERT INTO "carpool"."kesplus_module_menu" ("id","code","title","icon","classify","url","outer_link","component","hidden_flag","enabled","create_by","create_time","update_time","tenant_id","module_id","dept_id","parent_id","obj_type","sort_num") VALUES ('fc2a3badb3651b0345f5f6d293ee309c','menu_cp_dashboard','实时拼车看板','DataAnalysis',0,'/carpool/dashboard',false,'/src/views/carpool/dashboard.vue',false,1,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','13','obj',1);
INSERT INTO "carpool"."kesplus_module_menu" ("id","code","title","icon","classify","url","outer_link","component","hidden_flag","enabled","create_by","create_time","update_time","tenant_id","module_id","dept_id","parent_id","obj_type","sort_num") VALUES ('c4fc4eabcb4d559acbbbe5920ec1967e','menu_cp_trip','拼车大厅','Van',0,'/carpool/cp-trip',false,'/src/views/carpool/cp-trip/index.vue',false,1,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','13','obj',2);
INSERT INTO "carpool"."kesplus_module_menu" ("id","code","title","icon","classify","url","outer_link","component","hidden_flag","enabled","create_by","create_time","update_time","tenant_id","module_id","dept_id","parent_id","obj_type","sort_num") VALUES ('4d7f0410cadd7712aa6087b7f44ca906','menu_cp_booking','占座订单','Ticket',0,'/carpool/cp-booking',false,'/src/views/carpool/cp-booking/index.vue',false,1,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','13','obj',3);
INSERT INTO "carpool"."kesplus_module_menu" ("id","code","title","icon","classify","url","outer_link","component","hidden_flag","enabled","create_by","create_time","update_time","tenant_id","module_id","dept_id","parent_id","obj_type","sort_num") VALUES ('434ebb53541ae43f872d81fd31764b09','menu_cp_dispute','违约申诉仲裁','Warning',0,'/carpool/cp-dispute',false,'/src/views/carpool/cp-dispute/index.vue',false,1,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','13','obj',4);
INSERT INTO "carpool"."kesplus_module_menu" ("id","code","title","icon","classify","url","outer_link","component","hidden_flag","enabled","create_by","create_time","update_time","tenant_id","module_id","dept_id","parent_id","obj_type","sort_num") VALUES ('38c60f246400f77e8fe11c8ec508548a','menu_cp_credit_log','信用变动流水','Document',0,'/carpool/cp-credit-log',false,'/src/views/carpool/cp-credit-log/index.vue',false,1,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','13','obj',5);

-- 5. 注册功能/按钮/接口权限点 (kesplus_module_permission)
INSERT INTO "base"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('c2bf689e8f16a18ff9efea546baf9e81','base','0','新增学生','cpStudent:add','obj','4e2af3f0c342da1709f6a08074c52ea6','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'3d5d9b442e3f4e1eafac1343054b0b20',1,0);
INSERT INTO "base"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('20df3724b0bbdca2b1658914147c1613','base','0','编辑学生','cpStudent:edit','obj','4e2af3f0c342da1709f6a08074c52ea6','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'3d5d9b442e3f4e1eafac1343054b0b20',2,0);
INSERT INTO "base"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('f64634d458b1237b7c8175867abe39a6','base','0','查看学生','cpStudent:detail','obj','4e2af3f0c342da1709f6a08074c52ea6','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'3d5d9b442e3f4e1eafac1343054b0b20',3,0);
INSERT INTO "base"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('101082b765890a4019946f90a16dfd94','base','0','删除学生','cpStudent:del','obj','4e2af3f0c342da1709f6a08074c52ea6','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'3d5d9b442e3f4e1eafac1343054b0b20',4,0);
INSERT INTO "base"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('f3c40ac98bd49f3104174ee4222a9942','base','0','新增集散点','cpLocation:add','obj','7c52d100cf926a6cb4eebf40534d3165','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'3d5d9b442e3f4e1eafac1343054b0b20',1,0);
INSERT INTO "base"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('d3e4335335e6aa9e9c2382da72529d63','base','0','编辑集散点','cpLocation:edit','obj','7c52d100cf926a6cb4eebf40534d3165','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'3d5d9b442e3f4e1eafac1343054b0b20',2,0);
INSERT INTO "base"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('d41faef2949004afa131c83e4c667ae6','base','0','查看集散点','cpLocation:detail','obj','7c52d100cf926a6cb4eebf40534d3165','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'3d5d9b442e3f4e1eafac1343054b0b20',3,0);
INSERT INTO "base"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('fcbdf7a035abe1ac1c66969d48fd8071','base','0','删除集散点','cpLocation:del','obj','7c52d100cf926a6cb4eebf40534d3165','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'3d5d9b442e3f4e1eafac1343054b0b20',4,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('8370e9c598c3f5239b17be4bf78e4d23','carpool','0','查看实时拼车看板','carpool:dashboard:view','obj','fc2a3badb3651b0345f5f6d293ee309c','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',1,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('b8d6e7a8367aaff098eb5af22f7e850d','carpool','0','查看个人信用概览','carpool:profile:view','obj','fc2a3badb3651b0345f5f6d293ee309c','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',2,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('0751f44674d4cca12c6c607aa1c4a6c9','carpool','0','发起拼车','cpTrip:add','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',1,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('ca09c87abb1a653a88df2ae6fb206137','carpool','0','编辑行程','cpTrip:edit','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',2,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('e98425b4ca3824739aecf9217d6b54ca','carpool','0','查看行程','cpTrip:detail','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',3,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('ec1f1af85b1570248a29f689283eed24','carpool','0','删除行程','cpTrip:del','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',4,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('5625ee787955c107860672a1f778a3f1','carpool','0','实时算价预览','carpool:trip:preview','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',5,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('d4b162778e2bf0614bddaa17a4a37c3a','carpool','0','快捷占座','carpool:trip:quickJoin','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',6,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('dbffb7a296e655770870adb45b467765','carpool','0','清理过期车次','carpool:trip:closeExpired','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',7,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('3b68769c4d0dff5610123af8a5a43bf7','carpool','0','集散点下拉选择','cpLocation:select','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',8,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('3fb7ff8407203d0231a9c428af6143fe','carpool','0','学生下拉选择','cpStudent:select','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',9,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('b83bda79a13f429a6c146cdc363ba310','carpool','0','行程下拉选择','cpTrip:select','obj','c4fc4eabcb4d559acbbbe5920ec1967e','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',10,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('fa1200ae06e96ff7452446007c54a46d','carpool','0','新增占座','cpBooking:add','obj','4d7f0410cadd7712aa6087b7f44ca906','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',1,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('cd7b43f4fc35972e4d5687332f567920','carpool','0','变更或取消占座','cpBooking:edit','obj','4d7f0410cadd7712aa6087b7f44ca906','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',2,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('4b7dda49e66968124cb534bd3838b85c','carpool','0','查看占座','cpBooking:detail','obj','4d7f0410cadd7712aa6087b7f44ca906','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',3,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('95452559e7edd1dd91c696063c4506c5','carpool','0','删除占座','cpBooking:del','obj','4d7f0410cadd7712aa6087b7f44ca906','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',4,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('ec51a5bd256dbb380291f61edeb22e9b','carpool','0','发起违约申诉','cpDispute:add','obj','434ebb53541ae43f872d81fd31764b09','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',1,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('4ee2ed299f428c7e57fd792625ab5f1e','carpool','0','修改申诉','cpDispute:edit','obj','434ebb53541ae43f872d81fd31764b09','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',2,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('5c7e41d32c4b2f87d66e47383b3d7267','carpool','0','查看申诉','cpDispute:detail','obj','434ebb53541ae43f872d81fd31764b09','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',3,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('6590720e854effe197cc7e7858a2e9cb','carpool','0','删除申诉','cpDispute:del','obj','434ebb53541ae43f872d81fd31764b09','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',4,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('7caedaaa11d3cedc6dcc808a1f6f84c4','carpool','0','仲裁判定违约/驳回','cpDispute:arbitrate','obj','434ebb53541ae43f872d81fd31764b09','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',5,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('c44129fe2d8bbdb1e2238e8a4c05bd61','carpool','0','补录流水','cpCreditLog:add','obj','38c60f246400f77e8fe11c8ec508548a','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',1,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('c0baba29100029b36372d077d5f000ce','carpool','0','修改流水','cpCreditLog:edit','obj','38c60f246400f77e8fe11c8ec508548a','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',2,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('9b9c2d1d2a54a8e23e68aa5f9411d351','carpool','0','查看流水','cpCreditLog:detail','obj','38c60f246400f77e8fe11c8ec508548a','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',3,0);
INSERT INTO "carpool"."kesplus_module_permission" ("id","module_code","dept_id","name","code","obj_type","parent_id","status","create_by","create_time","module_id","sort_num","custom") VALUES ('3611ff87999f92328421b62fc93ab5e7','carpool','0','删除流水','cpCreditLog:del','obj','38c60f246400f77e8fe11c8ec508548a','1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'881bf3a9ef464d4e833cb667f4ead97f',4,0);

-- 6. 注册 RESTful 接口 (36 标准 CRUD + 5 自定义 JSONB 业务接口)
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","path","type","title","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","create_time","update_time","create_by","dept_id","obj_type","sort_num","is_anonymous") VALUES ('afa127cce558cf63c5fc996c80aa2751','9','/',4,'学生信用档案',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','dir',1,0);
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('3c0d0fb33f6f24d74dd43e71ddee753e','afa127cce558cf63c5fc996c80aa2751','cpStudent:add','/cpStudent/add','/base/cpStudent/add','新增学生信用档案','POST','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_student".add(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,1,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('a95841f397ac1bdb70e90b1391543cfc','3c0d0fb33f6f24d74dd43e71ddee753e','c2bf689e8f16a18ff9efea546baf9e81',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('b884586f913ff73bae8a04598a624db0','afa127cce558cf63c5fc996c80aa2751','cpStudent:update','/cpStudent/update','/base/cpStudent/update','修改学生信用档案','PUT','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_student".update(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,2,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('13a5241382c42f54375b06501f3a7b96','b884586f913ff73bae8a04598a624db0','20df3724b0bbdca2b1658914147c1613',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('7d8e23355dd40ef5c4a8b7e14b6659bd','afa127cce558cf63c5fc996c80aa2751','cpStudent:del','/cpStudent/del','/base/cpStudent/del','删除学生信用档案','DELETE','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','CALL "base"."pkg_cp_student".del(ids)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "ids", "paramType": "IN"}]'::jsonb,3,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('f457e06a5e0f0c48b1e586d3f8acb9dc','7d8e23355dd40ef5c4a8b7e14b6659bd','101082b765890a4019946f90a16dfd94',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('41e00531231a7df0c712b06a557ffde9','afa127cce558cf63c5fc996c80aa2751','cpStudent:detail','/cpStudent/detail','/base/cpStudent/detail','查看学生信用档案详情','GET','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_student".get_by_id(id)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "id", "paramType": "IN"}]'::jsonb,4,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('9473e416ab581b3a7fa5535e6b3da5f9','41e00531231a7df0c712b06a557ffde9','f64634d458b1237b7c8175867abe39a6',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('991932ef6712d607a9c2ac6eb192455f','afa127cce558cf63c5fc996c80aa2751','cpStudent:list','/cpStudent/list','/base/cpStudent/list','学生信用档案列表','GET','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_student".list(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,5,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('149646a0ce189f463fae6b53df893b32','991932ef6712d607a9c2ac6eb192455f','f64634d458b1237b7c8175867abe39a6',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('4a1acfcc2dd1461863abe17fc0b9a182','991932ef6712d607a9c2ac6eb192455f','3fb7ff8407203d0231a9c428af6143fe',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('530431df2bac4de3199e12ec18b6a58b','afa127cce558cf63c5fc996c80aa2751','cpStudent:page','/cpStudent/page','/base/cpStudent/page','学生信用档案分页查询','GET','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_student".page(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,6,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('c66d6eb7fbc7dde239187193ba2dcd12','530431df2bac4de3199e12ec18b6a58b','f64634d458b1237b7c8175867abe39a6',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","path","type","title","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","create_time","update_time","create_by","dept_id","obj_type","sort_num","is_anonymous") VALUES ('2069dbf9a40f4c369d6b812d366ee94e','9','/',4,'高频集散点',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','dir',2,0);
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('78f4570362e97127b915b09a395903b9','2069dbf9a40f4c369d6b812d366ee94e','cpLocation:add','/cpLocation/add','/base/cpLocation/add','新增高频集散点','POST','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_location".add(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,1,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('db98c3e900e47791f162a28b30037962','78f4570362e97127b915b09a395903b9','f3c40ac98bd49f3104174ee4222a9942',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('7a8234a9b742146fa300f2b0201d2752','2069dbf9a40f4c369d6b812d366ee94e','cpLocation:update','/cpLocation/update','/base/cpLocation/update','修改高频集散点','PUT','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_location".update(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,2,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('7871e0293178d6d282963bbf7dd80363','7a8234a9b742146fa300f2b0201d2752','d3e4335335e6aa9e9c2382da72529d63',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('5356c8cb0e994a98a9ecbea230fca83b','2069dbf9a40f4c369d6b812d366ee94e','cpLocation:del','/cpLocation/del','/base/cpLocation/del','删除高频集散点','DELETE','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','CALL "base"."pkg_cp_location".del(ids)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "ids", "paramType": "IN"}]'::jsonb,3,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('4dbc253dfce46d4daca0ca3fd4a48c97','5356c8cb0e994a98a9ecbea230fca83b','fcbdf7a035abe1ac1c66969d48fd8071',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('6584eb46d86f82551d71edef703c0f93','2069dbf9a40f4c369d6b812d366ee94e','cpLocation:detail','/cpLocation/detail','/base/cpLocation/detail','查看高频集散点详情','GET','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_location".get_by_id(id)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "id", "paramType": "IN"}]'::jsonb,4,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('dc7ba121327d1ae1bf6e8eebe9a667dd','6584eb46d86f82551d71edef703c0f93','d41faef2949004afa131c83e4c667ae6',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('cf16f494538f4458b212ddc8c08ba73c','2069dbf9a40f4c369d6b812d366ee94e','cpLocation:list','/cpLocation/list','/base/cpLocation/list','高频集散点列表','GET','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_location".list(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,5,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('f4dcdb3ee198d606d4976ee295a3a2ab','cf16f494538f4458b212ddc8c08ba73c','d41faef2949004afa131c83e4c667ae6',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('26844284e240513dc3923a15f645d96a','cf16f494538f4458b212ddc8c08ba73c','3b68769c4d0dff5610123af8a5a43bf7',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "base"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('55ad65f63c788a0ddb9f62d8de717d51','2069dbf9a40f4c369d6b812d366ee94e','cpLocation:page','/cpLocation/page','/base/cpLocation/page','高频集散点分页查询','GET','JSON','SQL',0,0,'3d5d9b442e3f4e1eafac1343054b0b20','0',0,1,'41d366c3ffe4414bb45f474940830af2','base',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "base"."pkg_cp_location".page(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,6,0);
INSERT INTO "base"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('35052554e0fa774299795de0ebcfb7db','55ad65f63c788a0ddb9f62d8de717d51','d41faef2949004afa131c83e4c667ae6',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','3d5d9b442e3f4e1eafac1343054b0b20','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","path","type","title","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","create_time","update_time","create_by","dept_id","obj_type","sort_num","is_anonymous") VALUES ('99d09b1eb2b36b49fcb677e819c3ec0d','9','/',4,'拼车行程大厅',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','dir',1,0);
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('4dfe5ef3c5932707986bd1d07809a0f2','99d09b1eb2b36b49fcb677e819c3ec0d','cpTrip:add','/cpTrip/add','/carpool/cpTrip/add','新增拼车行程大厅','POST','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_trip".add(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,1,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('6243d72e8a145f41f5480f9ac05a7fea','4dfe5ef3c5932707986bd1d07809a0f2','0751f44674d4cca12c6c607aa1c4a6c9',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('87fe84fe8ad14a9bdac58d173f9e0dee','99d09b1eb2b36b49fcb677e819c3ec0d','cpTrip:update','/cpTrip/update','/carpool/cpTrip/update','修改拼车行程大厅','PUT','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_trip".update(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,2,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('29b55fe0402222c5fecee8a4d68c4c6e','87fe84fe8ad14a9bdac58d173f9e0dee','ca09c87abb1a653a88df2ae6fb206137',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('ffaea76bd8493b531cf2580cbacaca8e','99d09b1eb2b36b49fcb677e819c3ec0d','cpTrip:del','/cpTrip/del','/carpool/cpTrip/del','删除拼车行程大厅','DELETE','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','CALL "carpool"."pkg_cp_trip".del(ids)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "ids", "paramType": "IN"}]'::jsonb,3,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('ead444a5d44fbeff59a64ac2fe4264ef','ffaea76bd8493b531cf2580cbacaca8e','ec1f1af85b1570248a29f689283eed24',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('83e55ba2e5318d01d169578df526ba4a','99d09b1eb2b36b49fcb677e819c3ec0d','cpTrip:detail','/cpTrip/detail','/carpool/cpTrip/detail','查看拼车行程大厅详情','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_trip".get_by_id(id)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "id", "paramType": "IN"}]'::jsonb,4,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('f4ee12420e4e3a004f628ca5f77ad979','83e55ba2e5318d01d169578df526ba4a','e98425b4ca3824739aecf9217d6b54ca',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('6b563af44f952264a76892b7c110ae0d','99d09b1eb2b36b49fcb677e819c3ec0d','cpTrip:list','/cpTrip/list','/carpool/cpTrip/list','拼车行程大厅列表','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_trip".list(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,5,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('a2a8d03e2d912944450c691cac654326','6b563af44f952264a76892b7c110ae0d','e98425b4ca3824739aecf9217d6b54ca',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('2f5304cd60a6bd54b3faa299da49043f','6b563af44f952264a76892b7c110ae0d','b83bda79a13f429a6c146cdc363ba310',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('bb715b8d2e1c65bd752e3d02942933ba','99d09b1eb2b36b49fcb677e819c3ec0d','cpTrip:page','/cpTrip/page','/carpool/cpTrip/page','拼车行程大厅分页查询','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_trip".page(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,6,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('2a17ce8b41f374a54008e4f2bb7d71ff','bb715b8d2e1c65bd752e3d02942933ba','e98425b4ca3824739aecf9217d6b54ca',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","path","type","title","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","create_time","update_time","create_by","dept_id","obj_type","sort_num","is_anonymous") VALUES ('442c9e8a7a9841b62764265a5caad846','9','/',4,'占座订单',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','dir',2,0);
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('40272f0fe2b3d0fe7c095d32aec29511','442c9e8a7a9841b62764265a5caad846','cpBooking:add','/cpBooking/add','/carpool/cpBooking/add','新增占座订单','POST','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_booking".add(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,1,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('eb500a4b6a4cabe6e5f0552da620cb29','40272f0fe2b3d0fe7c095d32aec29511','fa1200ae06e96ff7452446007c54a46d',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('d7cdc0f944fcdd26c06b041e411c2354','442c9e8a7a9841b62764265a5caad846','cpBooking:update','/cpBooking/update','/carpool/cpBooking/update','修改占座订单','PUT','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_booking".update(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,2,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('8db8c99c68525f14048c07f0fed5298b','d7cdc0f944fcdd26c06b041e411c2354','cd7b43f4fc35972e4d5687332f567920',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('a12d8487b705b7c074df980ec354fb05','442c9e8a7a9841b62764265a5caad846','cpBooking:del','/cpBooking/del','/carpool/cpBooking/del','删除占座订单','DELETE','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','CALL "carpool"."pkg_cp_booking".del(ids)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "ids", "paramType": "IN"}]'::jsonb,3,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('29fdab5739cd0929102958f859367d7d','a12d8487b705b7c074df980ec354fb05','95452559e7edd1dd91c696063c4506c5',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('c085cf07a187e7b68600b542a2536331','442c9e8a7a9841b62764265a5caad846','cpBooking:detail','/cpBooking/detail','/carpool/cpBooking/detail','查看占座订单详情','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_booking".get_by_id(id)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "id", "paramType": "IN"}]'::jsonb,4,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('cb86ea22c1d346a4f96da5c723d8955a','c085cf07a187e7b68600b542a2536331','4b7dda49e66968124cb534bd3838b85c',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('ba1cc56ca7df59ed6804540be63e4ae5','442c9e8a7a9841b62764265a5caad846','cpBooking:list','/cpBooking/list','/carpool/cpBooking/list','占座订单列表','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_booking".list(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,5,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('8312d7353012c583187c72ed00b5546b','ba1cc56ca7df59ed6804540be63e4ae5','4b7dda49e66968124cb534bd3838b85c',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('9a60e5d9b914d89628567db5866fba3a','442c9e8a7a9841b62764265a5caad846','cpBooking:page','/cpBooking/page','/carpool/cpBooking/page','占座订单分页查询','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_booking".page(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,6,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('f9137ca25764a820f18a3f1aeee191c9','9a60e5d9b914d89628567db5866fba3a','4b7dda49e66968124cb534bd3838b85c',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","path","type","title","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","create_time","update_time","create_by","dept_id","obj_type","sort_num","is_anonymous") VALUES ('2f7ce3dc34f15c03eea3567f74ef004d','9','/',4,'违约申诉仲裁',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','dir',3,0);
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('723fc4750b84665b041cf593abb5117a','2f7ce3dc34f15c03eea3567f74ef004d','cpDispute:add','/cpDispute/add','/carpool/cpDispute/add','新增违约申诉仲裁','POST','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_dispute".add(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,1,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('49877dc0bc11843bf98a065db5957e95','723fc4750b84665b041cf593abb5117a','ec51a5bd256dbb380291f61edeb22e9b',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('167f2ac05fa518e2819061876566123c','2f7ce3dc34f15c03eea3567f74ef004d','cpDispute:update','/cpDispute/update','/carpool/cpDispute/update','修改违约申诉仲裁','PUT','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_dispute".update(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,2,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('cc6c48e73c958e16aa23b15e69cb1b86','167f2ac05fa518e2819061876566123c','4ee2ed299f428c7e57fd792625ab5f1e',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('f02f313468490095e6cbc6b1f0630630','167f2ac05fa518e2819061876566123c','7caedaaa11d3cedc6dcc808a1f6f84c4',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('b648a0b027fbb3f580a28b7317d1422f','2f7ce3dc34f15c03eea3567f74ef004d','cpDispute:del','/cpDispute/del','/carpool/cpDispute/del','删除违约申诉仲裁','DELETE','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','CALL "carpool"."pkg_cp_dispute".del(ids)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "ids", "paramType": "IN"}]'::jsonb,3,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('0c1c800e9f062470a6d012cad279aef4','b648a0b027fbb3f580a28b7317d1422f','6590720e854effe197cc7e7858a2e9cb',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('bb0905363d2152ed328325445bb31b6e','2f7ce3dc34f15c03eea3567f74ef004d','cpDispute:detail','/cpDispute/detail','/carpool/cpDispute/detail','查看违约申诉仲裁详情','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_dispute".get_by_id(id)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "id", "paramType": "IN"}]'::jsonb,4,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('fc82233093164991ff44f8db816f6988','bb0905363d2152ed328325445bb31b6e','5c7e41d32c4b2f87d66e47383b3d7267',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('589fb4b5606bc72626e3ff4e286955ed','2f7ce3dc34f15c03eea3567f74ef004d','cpDispute:list','/cpDispute/list','/carpool/cpDispute/list','违约申诉仲裁列表','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_dispute".list(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,5,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('d66ee3364aba7c9cf8328c6d01e8791b','589fb4b5606bc72626e3ff4e286955ed','5c7e41d32c4b2f87d66e47383b3d7267',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('03fb42c90c453bf6bd4aa2d9c3cfb917','2f7ce3dc34f15c03eea3567f74ef004d','cpDispute:page','/cpDispute/page','/carpool/cpDispute/page','违约申诉仲裁分页查询','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_dispute".page(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,6,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('5936dc558ee14f46ef7dd702319607de','03fb42c90c453bf6bd4aa2d9c3cfb917','5c7e41d32c4b2f87d66e47383b3d7267',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","path","type","title","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","create_time","update_time","create_by","dept_id","obj_type","sort_num","is_anonymous") VALUES ('681189e4db319914c0620e423f8ae440','9','/',4,'信用变动流水',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','dir',4,0);
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('0cfbf2999fd79e6ec5baa493d7d433ef','681189e4db319914c0620e423f8ae440','cpCreditLog:add','/cpCreditLog/add','/carpool/cpCreditLog/add','新增信用变动流水','POST','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_credit_log".add(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,1,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('4bab04ec752f94026242991798d2c032','0cfbf2999fd79e6ec5baa493d7d433ef','c44129fe2d8bbdb1e2238e8a4c05bd61',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('5015d2ef2403987e322d81858942dfe2','681189e4db319914c0620e423f8ae440','cpCreditLog:update','/cpCreditLog/update','/carpool/cpCreditLog/update','修改信用变动流水','PUT','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_credit_log".update(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,2,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('7bd00ac84c03d82f67b41602414d4a6e','5015d2ef2403987e322d81858942dfe2','c0baba29100029b36372d077d5f000ce',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('3d58437e5d78388c43f6d09faeb33935','681189e4db319914c0620e423f8ae440','cpCreditLog:del','/cpCreditLog/del','/carpool/cpCreditLog/del','删除信用变动流水','DELETE','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','CALL "carpool"."pkg_cp_credit_log".del(ids)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "ids", "paramType": "IN"}]'::jsonb,3,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('3406dadebc75bec394b9cbc8b71305f0','3d58437e5d78388c43f6d09faeb33935','3611ff87999f92328421b62fc93ab5e7',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('3aa65345b6868074d84f523ab9227c07','681189e4db319914c0620e423f8ae440','cpCreditLog:detail','/cpCreditLog/detail','/carpool/cpCreditLog/detail','查看信用变动流水详情','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_credit_log".get_by_id(id)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "id", "paramType": "IN"}]'::jsonb,4,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('7c6b961301b7459ebba2b84fdfd79fff','3aa65345b6868074d84f523ab9227c07','9b9c2d1d2a54a8e23e68aa5f9411d351',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('004a0978ae4c21fed07e32eb3600f111','681189e4db319914c0620e423f8ae440','cpCreditLog:list','/cpCreditLog/list','/carpool/cpCreditLog/list','信用变动流水列表','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_credit_log".list(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,5,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('514939e42e972dc689fd5cc3114d29ea','004a0978ae4c21fed07e32eb3600f111','9b9c2d1d2a54a8e23e68aa5f9411d351',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('d4a72aeeddddadce6d68e07a08f95e39','681189e4db319914c0620e423f8ae440','cpCreditLog:page','/cpCreditLog/page','/carpool/cpCreditLog/page','信用变动流水分页查询','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."pkg_cp_credit_log".page(jsonData)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 0, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,6,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('e19e47351006313e5139b374ba9a2447','d4a72aeeddddadce6d68e07a08f95e39','9b9c2d1d2a54a8e23e68aa5f9411d351',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","path","type","title","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","create_time","update_time","create_by","dept_id","obj_type","sort_num","is_anonymous") VALUES ('9540f25236c6648e67e17ccc2a2e4eb6','9','/',4,'自定义拼车业务接口',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','dir',5,0);
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('aa0f4dbc64fb021e40ba7b20b9e09f47','9540f25236c6648e67e17ccc2a2e4eb6','carpool:dashboardStats','/dashboardStats','/carpool/dashboardStats','实时拼车看板统计','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."fn_get_dashboard_stats"()','[]'::jsonb,1,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('82465816f19e169b5c2bc365b29aeb5e','aa0f4dbc64fb021e40ba7b20b9e09f47','8370e9c598c3f5239b17be4bf78e4d23',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('6b840127faf2c2f4b4e5ade81b4e3946','9540f25236c6648e67e17ccc2a2e4eb6','carpool:calcJoinPreview','/calcJoinPreview','/carpool/calcJoinPreview','加入拼车实时算价预览','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."fn_calc_join_preview"(tripCode)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 1, "paramName": "tripCode", "paramType": "IN"}]'::jsonb,2,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('7d1326b3fb63c83c44bb7b502ff1cb6c','6b840127faf2c2f4b4e5ade81b4e3946','5625ee787955c107860672a1f778a3f1',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('9141f80b44e69e70a532fde3de435a8c','9540f25236c6648e67e17ccc2a2e4eb6','carpool:quickJoinTrip','/quickJoinTrip','/carpool/quickJoinTrip','快捷占座事务提交','POST','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."fn_quick_join_trip"(jsonData::jsonb)','[{"paramId": "paramId-0", "dataType": "JSON", "required": 1, "paramName": "jsonData", "paramType": "IN"}]'::jsonb,3,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('5d7e531607eefe0b41a9c7ede7ebfe52','9141f80b44e69e70a532fde3de435a8c','d4b162778e2bf0614bddaa17a4a37c3a',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('f59941d25567ec9f910f07beb9d4d3b5','9540f25236c6648e67e17ccc2a2e4eb6','carpool:runCloseExpired','/runCloseExpired','/carpool/runCloseExpired','一键清理过期车次','POST','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."fn_run_close_expired"()','[]'::jsonb,4,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('039ebe26ebf3163cdce77c2a8e105bc9','f59941d25567ec9f910f07beb9d4d3b5','dbffb7a296e655770870adb45b467765',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');
INSERT INTO "carpool"."kesplus_module_restful" ("id","parent_id","code","path","full_path","title","method","return_type","source_type","auth_status","show_sort","module_id","tenant_id","sys_api","enabled","app_id","service_code","create_time","update_time","create_by","dept_id","obj_type","sql_content","params","sort_num","is_anonymous") VALUES ('9dd74e2666073b758d597cce7f529eea','9540f25236c6648e67e17ccc2a2e4eb6','carpool:myProfile','/myProfile','/carpool/myProfile','欢迎页个人信用与统计','GET','JSON','SQL',0,0,'881bf3a9ef464d4e833cb667f4ead97f','0',0,1,'41d366c3ffe4414bb45f474940830af2','carpool',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','0','obj','SELECT "carpool"."fn_get_student_profile"(studentNo)','[{"paramId": "paramId-0", "dataType": "VARCHAR", "required": 0, "paramName": "studentNo", "paramType": "IN"}]'::jsonb,5,0);
INSERT INTO "carpool"."kesplus_module_restful_permission" ("id","restful_id","permission_id","create_time","update_time","create_by","module_id","dept_id","tenant_id") VALUES ('98b4e5d7172a88294e2d14d677d83df2','9dd74e2666073b758d597cce7f529eea','b8d6e7a8367aaff098eb5af22f7e850d',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP,'d3be6f8f88f24a8b8938a8bff84cbf5b','881bf3a9ef464d4e833cb667f4ead97f','0','0');

-- 7. 注册普通学生角色 (student)
INSERT INTO "carpool"."kesplus_module_role" ("id","name","code","description","global_flag","role_level","data_scope","classify","role_type","hidden_flag","db_role_code","enabled","create_by","create_time","tenant_id","module_id","dept_id","obj_type","parent_id","sort_num") VALUES ('98563a9ab5fc98863d5045c0e30b2788','普通学生','student','校园拼车普通学生角色：可看看板、发车、占座、申诉，仅查看本人订单/申诉/信用流水',true,1,'0',2,0,false,'r:carpoolweb:student',1,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','obj','11',1);

-- 8. 分配角色菜单与接口权限 (developmentRole / appAdmin / student / appBase)
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('daefb80dd560ee8bfdb249ee3bb20abe','4fc4d87dcab3488cb3d7487a58928af3','4e2af3f0c342da1709f6a08074c52ea6','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('eb79944f80bc8e6b6ff4154fe64c17d1','4fc4d87dcab3488cb3d7487a58928af3','7c52d100cf926a6cb4eebf40534d3165','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('063bd0ed746c255d02350c7e6b64e598','4fc4d87dcab3488cb3d7487a58928af3','fc2a3badb3651b0345f5f6d293ee309c','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('18287cb23b2215c0a1835738ef35887a','4fc4d87dcab3488cb3d7487a58928af3','c4fc4eabcb4d559acbbbe5920ec1967e','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('b2248d803614d088325dce5381045f84','4fc4d87dcab3488cb3d7487a58928af3','4d7f0410cadd7712aa6087b7f44ca906','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('113abb8a50f10544e98f3db371852c48','4fc4d87dcab3488cb3d7487a58928af3','434ebb53541ae43f872d81fd31764b09','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('9ff6120ff30283e9f4b4b88178c81fca','4fc4d87dcab3488cb3d7487a58928af3','38c60f246400f77e8fe11c8ec508548a','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('07f765323e7d0c475a8ab58e483497e2','4fc4d87dcab3488cb3d7487a58928af3','c2bf689e8f16a18ff9efea546baf9e81','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('2478fb109359fe4afeaff9e770326efb','4fc4d87dcab3488cb3d7487a58928af3','20df3724b0bbdca2b1658914147c1613','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('38ed5a6e8651a45073649fd8c3fb0620','4fc4d87dcab3488cb3d7487a58928af3','f64634d458b1237b7c8175867abe39a6','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('a882faaa1124ed7b1863d12e203c93c5','4fc4d87dcab3488cb3d7487a58928af3','101082b765890a4019946f90a16dfd94','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('1704f77f9f19edba7b298098fb7443dc','4fc4d87dcab3488cb3d7487a58928af3','f3c40ac98bd49f3104174ee4222a9942','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('6d697712c62250a0934eb55a654cfc8c','4fc4d87dcab3488cb3d7487a58928af3','d3e4335335e6aa9e9c2382da72529d63','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('d16f117eec0d1793250102fe10cfb019','4fc4d87dcab3488cb3d7487a58928af3','d41faef2949004afa131c83e4c667ae6','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('43bb71bb0d48312b3bba125d3a8a33de','4fc4d87dcab3488cb3d7487a58928af3','fcbdf7a035abe1ac1c66969d48fd8071','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('b5bcf702875c8885637f28821caa014c','4fc4d87dcab3488cb3d7487a58928af3','8370e9c598c3f5239b17be4bf78e4d23','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('2f2d3c954ba21842166fc2ad6171515e','4fc4d87dcab3488cb3d7487a58928af3','b8d6e7a8367aaff098eb5af22f7e850d','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('c5f6ab059e801eeb0a9d8289f1b76c4e','4fc4d87dcab3488cb3d7487a58928af3','0751f44674d4cca12c6c607aa1c4a6c9','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('9687eec5476de43a37555e1ccf03ec55','4fc4d87dcab3488cb3d7487a58928af3','ca09c87abb1a653a88df2ae6fb206137','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('58d1f487af2b12b4801fbc1510d749cb','4fc4d87dcab3488cb3d7487a58928af3','e98425b4ca3824739aecf9217d6b54ca','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('632b8a96448116f640c88f8885786b6f','4fc4d87dcab3488cb3d7487a58928af3','ec1f1af85b1570248a29f689283eed24','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('774176f7139d90747ad11d5b3b01285d','4fc4d87dcab3488cb3d7487a58928af3','5625ee787955c107860672a1f778a3f1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('35bc9924eac638ea6f1b9f1705e76748','4fc4d87dcab3488cb3d7487a58928af3','d4b162778e2bf0614bddaa17a4a37c3a','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('93d6f844aa4122830d03b0081e14f6fe','4fc4d87dcab3488cb3d7487a58928af3','dbffb7a296e655770870adb45b467765','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('248b155cf381b3fc86e59b882c085e17','4fc4d87dcab3488cb3d7487a58928af3','3b68769c4d0dff5610123af8a5a43bf7','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('3f86858ef7856165d0703b24d2791083','4fc4d87dcab3488cb3d7487a58928af3','3fb7ff8407203d0231a9c428af6143fe','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('e9711a80f3c7b197c71aec201b67851b','4fc4d87dcab3488cb3d7487a58928af3','b83bda79a13f429a6c146cdc363ba310','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('4273774a28917a77e9f6e7fbd7a8334d','4fc4d87dcab3488cb3d7487a58928af3','fa1200ae06e96ff7452446007c54a46d','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('e6047835978f5fef3068a5a6353415c1','4fc4d87dcab3488cb3d7487a58928af3','cd7b43f4fc35972e4d5687332f567920','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('fb8a3c5ac932bd4d8b124c184bcefc6d','4fc4d87dcab3488cb3d7487a58928af3','4b7dda49e66968124cb534bd3838b85c','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('533d23810860b645d1f0dd304caf42ed','4fc4d87dcab3488cb3d7487a58928af3','95452559e7edd1dd91c696063c4506c5','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('4e0509b237ed46d1813eb35ba1273c01','4fc4d87dcab3488cb3d7487a58928af3','ec51a5bd256dbb380291f61edeb22e9b','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('51b53c04153c74385fc80cf22e5cfc65','4fc4d87dcab3488cb3d7487a58928af3','4ee2ed299f428c7e57fd792625ab5f1e','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('858d84840a27eeaeed08e803ce0f5127','4fc4d87dcab3488cb3d7487a58928af3','5c7e41d32c4b2f87d66e47383b3d7267','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('0d5953d1ce25d24d7f34167f544188b7','4fc4d87dcab3488cb3d7487a58928af3','6590720e854effe197cc7e7858a2e9cb','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('0aa7f4ddc1f5268d1cd1976e47e3a353','4fc4d87dcab3488cb3d7487a58928af3','7caedaaa11d3cedc6dcc808a1f6f84c4','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('4aef07b5ce9f3f5c7a0937ae7d49ce6a','4fc4d87dcab3488cb3d7487a58928af3','c44129fe2d8bbdb1e2238e8a4c05bd61','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('f1d3175cc9e1edeb30c1bb1420edca2d','4fc4d87dcab3488cb3d7487a58928af3','c0baba29100029b36372d077d5f000ce','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('c6f2c0d51d45ca5bf4839d85b3aa3acc','4fc4d87dcab3488cb3d7487a58928af3','9b9c2d1d2a54a8e23e68aa5f9411d351','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('d37b9f0808c0cfa71606cffbec03c5e7','4fc4d87dcab3488cb3d7487a58928af3','3611ff87999f92328421b62fc93ab5e7','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('9dc2035beaf885c0ae5c19a2fd48b8e6','4fc4d87dcab3488cb3d7487a58928af2','4e2af3f0c342da1709f6a08074c52ea6','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('c632c2ae927a7a10d13396afbb08507e','4fc4d87dcab3488cb3d7487a58928af2','7c52d100cf926a6cb4eebf40534d3165','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('a9aab1271095922da48938e9fe2545bf','4fc4d87dcab3488cb3d7487a58928af2','fc2a3badb3651b0345f5f6d293ee309c','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('2634e6e9b03a471bd47206b02520aeb4','4fc4d87dcab3488cb3d7487a58928af2','c4fc4eabcb4d559acbbbe5920ec1967e','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('714eb9c2ef811857b2ebefecb94e2f64','4fc4d87dcab3488cb3d7487a58928af2','4d7f0410cadd7712aa6087b7f44ca906','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('21f71685ae48c638bcf1022cc38503f0','4fc4d87dcab3488cb3d7487a58928af2','434ebb53541ae43f872d81fd31764b09','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('87ddc8d06af2bdfaa4fa84487ca1d71c','4fc4d87dcab3488cb3d7487a58928af2','38c60f246400f77e8fe11c8ec508548a','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('eaec91e38372e35f637e929bec2d44ed','4fc4d87dcab3488cb3d7487a58928af2','c2bf689e8f16a18ff9efea546baf9e81','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('f98c6a2d08d706e857db1dbe8a9e0de4','4fc4d87dcab3488cb3d7487a58928af2','20df3724b0bbdca2b1658914147c1613','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('f8cf222fafa6e4ebccd6ced0c9967a28','4fc4d87dcab3488cb3d7487a58928af2','f64634d458b1237b7c8175867abe39a6','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('4bedb7020fefc078b44e0722819a6074','4fc4d87dcab3488cb3d7487a58928af2','101082b765890a4019946f90a16dfd94','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('f68eede1f3a3f9e7883483da987aebca','4fc4d87dcab3488cb3d7487a58928af2','f3c40ac98bd49f3104174ee4222a9942','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('3515078093d7f35a994385a9994840f7','4fc4d87dcab3488cb3d7487a58928af2','d3e4335335e6aa9e9c2382da72529d63','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('02c84f358c397ef907c522aa58ed1927','4fc4d87dcab3488cb3d7487a58928af2','d41faef2949004afa131c83e4c667ae6','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "base"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('9454a0d59064d7c15305b958c53ec648','4fc4d87dcab3488cb3d7487a58928af2','fcbdf7a035abe1ac1c66969d48fd8071','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','3d5d9b442e3f4e1eafac1343054b0b20');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('c799d873fae152bea5e1bd192da48a58','4fc4d87dcab3488cb3d7487a58928af2','8370e9c598c3f5239b17be4bf78e4d23','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('373508496a725e26187b30d3377cba6e','4fc4d87dcab3488cb3d7487a58928af2','b8d6e7a8367aaff098eb5af22f7e850d','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('d933feb8a58354a73abd69b6eb8a71d4','4fc4d87dcab3488cb3d7487a58928af2','0751f44674d4cca12c6c607aa1c4a6c9','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('5439198935e26783283b0bb422babd11','4fc4d87dcab3488cb3d7487a58928af2','ca09c87abb1a653a88df2ae6fb206137','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('ca9ad25cd13b021462381bafa32e0581','4fc4d87dcab3488cb3d7487a58928af2','e98425b4ca3824739aecf9217d6b54ca','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('16b0cf763041e7895e94e0ff57357bd9','4fc4d87dcab3488cb3d7487a58928af2','ec1f1af85b1570248a29f689283eed24','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('6fceb5092d5b0fb53e943d5a19571288','4fc4d87dcab3488cb3d7487a58928af2','5625ee787955c107860672a1f778a3f1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('d9a17f71d79e1e54402eb647f9bc968a','4fc4d87dcab3488cb3d7487a58928af2','d4b162778e2bf0614bddaa17a4a37c3a','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('d1cc755b523519a20147d77585b7eb40','4fc4d87dcab3488cb3d7487a58928af2','dbffb7a296e655770870adb45b467765','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('8b8ce2983e606a4e24b7ec1ff18b10a5','4fc4d87dcab3488cb3d7487a58928af2','3b68769c4d0dff5610123af8a5a43bf7','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('4e30f3ef63a85d4c290a59a0bd8294bd','4fc4d87dcab3488cb3d7487a58928af2','3fb7ff8407203d0231a9c428af6143fe','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('02f99f0508c4b6cc4ffe7ec0a5f87d28','4fc4d87dcab3488cb3d7487a58928af2','b83bda79a13f429a6c146cdc363ba310','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('5f251926f45c1ff77759eddb1cdaf4ee','4fc4d87dcab3488cb3d7487a58928af2','fa1200ae06e96ff7452446007c54a46d','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('4bc74addf27d827207be8a1f8b460239','4fc4d87dcab3488cb3d7487a58928af2','cd7b43f4fc35972e4d5687332f567920','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('312adadededa4e53f9482f501b6da0ea','4fc4d87dcab3488cb3d7487a58928af2','4b7dda49e66968124cb534bd3838b85c','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('50e69bd7f09c577e4f59934ac49a850d','4fc4d87dcab3488cb3d7487a58928af2','95452559e7edd1dd91c696063c4506c5','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('0c42d3956e2a6756a5147f54ab67a738','4fc4d87dcab3488cb3d7487a58928af2','ec51a5bd256dbb380291f61edeb22e9b','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('04bb1a2494c89b118872f57fc5dac34b','4fc4d87dcab3488cb3d7487a58928af2','4ee2ed299f428c7e57fd792625ab5f1e','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('dfff36a458fe7a1c2c5b9f8d2e0def96','4fc4d87dcab3488cb3d7487a58928af2','5c7e41d32c4b2f87d66e47383b3d7267','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('615f0c2020702b1be231e97a0c1934a3','4fc4d87dcab3488cb3d7487a58928af2','6590720e854effe197cc7e7858a2e9cb','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('00543801c6c172de210eed3961e17ed4','4fc4d87dcab3488cb3d7487a58928af2','7caedaaa11d3cedc6dcc808a1f6f84c4','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('a2c1720efc78ea6547f74ecf5b6301fc','4fc4d87dcab3488cb3d7487a58928af2','c44129fe2d8bbdb1e2238e8a4c05bd61','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('85de02b66dae74a7fecf2d9d0e7254ca','4fc4d87dcab3488cb3d7487a58928af2','c0baba29100029b36372d077d5f000ce','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('d32901296194c8c420afebb82861d1a2','4fc4d87dcab3488cb3d7487a58928af2','9b9c2d1d2a54a8e23e68aa5f9411d351','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('fc4a3401119aa76f11c4cbe14e73b572','4fc4d87dcab3488cb3d7487a58928af2','3611ff87999f92328421b62fc93ab5e7','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('a9ce4591e9dbd78ae5789fe2954b306d','98563a9ab5fc98863d5045c0e30b2788','fc2a3badb3651b0345f5f6d293ee309c','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('753d51e6c941827ea83688341febd333','98563a9ab5fc98863d5045c0e30b2788','c4fc4eabcb4d559acbbbe5920ec1967e','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('9c2ddf4da573e8082eaf475c9af75b03','98563a9ab5fc98863d5045c0e30b2788','4d7f0410cadd7712aa6087b7f44ca906','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('d7563b27d22e7fca7f62c339006f6d2d','98563a9ab5fc98863d5045c0e30b2788','434ebb53541ae43f872d81fd31764b09','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('aa6d8aeb90f7525c09918b1d49421489','98563a9ab5fc98863d5045c0e30b2788','38c60f246400f77e8fe11c8ec508548a','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('a44d5c7f7839048bcd96b060b56ed5ad','98563a9ab5fc98863d5045c0e30b2788','8370e9c598c3f5239b17be4bf78e4d23','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('7ae5fdeef14b4afe2f69cf071c8dc250','98563a9ab5fc98863d5045c0e30b2788','b8d6e7a8367aaff098eb5af22f7e850d','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('24c245de6fffa64a3215d1b8a148869c','98563a9ab5fc98863d5045c0e30b2788','0751f44674d4cca12c6c607aa1c4a6c9','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('c68b5ccf484ab5cedc87daf0f3cfc18f','98563a9ab5fc98863d5045c0e30b2788','e98425b4ca3824739aecf9217d6b54ca','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('c7c7026656263612a2f970bf1f7ad75b','98563a9ab5fc98863d5045c0e30b2788','5625ee787955c107860672a1f778a3f1','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('16a027720682027adc5a23d97ce647a8','98563a9ab5fc98863d5045c0e30b2788','d4b162778e2bf0614bddaa17a4a37c3a','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('3905e13b42d18fceeb9ed432e56fed4d','98563a9ab5fc98863d5045c0e30b2788','3b68769c4d0dff5610123af8a5a43bf7','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('bf0a20bc327586db6b132f3c66b0b801','98563a9ab5fc98863d5045c0e30b2788','3fb7ff8407203d0231a9c428af6143fe','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('03bebe4010cd6dca9fe0f9eb11eef3a6','98563a9ab5fc98863d5045c0e30b2788','b83bda79a13f429a6c146cdc363ba310','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('03d2fa3e3a66be445e38cd159bb86c68','98563a9ab5fc98863d5045c0e30b2788','fa1200ae06e96ff7452446007c54a46d','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('4365603c231f907a31999b4d977ec8fd','98563a9ab5fc98863d5045c0e30b2788','cd7b43f4fc35972e4d5687332f567920','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('ffe38819934579d75f2dece36cc41ade','98563a9ab5fc98863d5045c0e30b2788','4b7dda49e66968124cb534bd3838b85c','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('ef30d9d55430fb36d9bd7a6ec76353f6','98563a9ab5fc98863d5045c0e30b2788','ec51a5bd256dbb380291f61edeb22e9b','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('c11935f26f200c7ffb6c1d8f3cb714fc','98563a9ab5fc98863d5045c0e30b2788','5c7e41d32c4b2f87d66e47383b3d7267','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('58d140c903109c06d1cfa763f715e4e1','98563a9ab5fc98863d5045c0e30b2788','9b9c2d1d2a54a8e23e68aa5f9411d351','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('ec8976eb595766da09c00baaf244e560','a5438851fa214cd49264ba9992925665','8370e9c598c3f5239b17be4bf78e4d23','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_permission" ("id","role_id","permission_id","create_by","create_time","dept_id","module_id") VALUES ('3c72fefd6492202c01f07b50cb34282b','a5438851fa214cd49264ba9992925665','b8d6e7a8367aaff098eb5af22f7e850d','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');

-- 9. 配置行级数据权限 (元数据 + 真实数据库 RLS 策略)
INSERT INTO "carpool"."kesplus_module_policy" ("id","code","name","enabled","create_by","create_time","dept_id","module_id","tenant_id","parent_id","obj_type","sort_num") VALUES ('c799c03a3c029b221407b34602887f64','cp_booking','占座订单表',0,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','10','dir',1);
INSERT INTO "carpool"."kesplus_module_policy" ("id","code","name","db_role_code","description","enabled","tables","create_by","create_time","dept_id","module_id","tenant_id","parent_id","obj_type","sort_num") VALUES ('28aa70ff523c2e04d6f72a7243fc91ce','all','所有数据','p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce','管理员查看全部数据',1,'[{"tableId": "5922879e3aeb610371a38024721c5d75", "authType": ["SELECT", "INSERT", "UPDATE", "DELETE"], "tableName": "cp_booking", "authColumn": [], "columnFlag": false, "schemaName": "carpool"}]'::jsonb,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','c799c03a3c029b221407b34602887f64','obj',1);
INSERT INTO "carpool"."kesplus_module_policy" ("id","code","name","db_role_code","description","enabled","params","tables","create_by","create_time","dept_id","module_id","tenant_id","parent_id","obj_type","sort_num") VALUES ('6fca2f9fb0a430ab9a73ea2664d7e4a3','self','仅本人占座订单','p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3','仅本人占座订单',1,'[{"id": "u1", "code": "CURRENT_USERNAME", "name": "CURRENT_USERNAME", "title": "当前登录学号/用户名", "dataType": "varchar", "variablePath": "USER/user/username"}]'::jsonb,'[{"tableId": "5922879e3aeb610371a38024721c5d75", "authType": ["SELECT", "INSERT", "UPDATE", "DELETE"], "tableName": "cp_booking", "authColumn": [], "columnFlag": false, "schemaName": "carpool", "authExpression": "passenger_no = session_variable(''USER/user/username'')::varchar"}]'::jsonb,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','c799c03a3c029b221407b34602887f64','obj',2);
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('dbfcabc6cb1a3400566ac6a7e2c5bfd1','p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce','carpool','cp_booking','28aa70ff523c2e04d6f72a7243fc91ce','policy_dbfcabc6cb1a3400566ac6a7e2c5bfd1','SELECT',false,'CREATE POLICY policy_dbfcabc6cb1a3400566ac6a7e2c5bfd1 ON "carpool"."cp_booking" FOR SELECT TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" USING ((TRUE))','DROP POLICY IF EXISTS policy_dbfcabc6cb1a3400566ac6a7e2c5bfd1 ON "carpool"."cp_booking"','GRANT SELECT ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce"','REVOKE SELECT ON TABLE "carpool"."cp_booking" FROM "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('ee0813461d9f174a572b04fd36b96c22','p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce','carpool','cp_booking','28aa70ff523c2e04d6f72a7243fc91ce','policy_ee0813461d9f174a572b04fd36b96c22','INSERT',false,'CREATE POLICY policy_ee0813461d9f174a572b04fd36b96c22 ON "carpool"."cp_booking" FOR INSERT TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" WITH CHECK ((TRUE))','DROP POLICY IF EXISTS policy_ee0813461d9f174a572b04fd36b96c22 ON "carpool"."cp_booking"','GRANT INSERT ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce"','REVOKE INSERT ON TABLE "carpool"."cp_booking" FROM "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('14d4b664295e6b12e9b94202c5ade51a','p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce','carpool','cp_booking','28aa70ff523c2e04d6f72a7243fc91ce','policy_14d4b664295e6b12e9b94202c5ade51a','UPDATE',false,'CREATE POLICY policy_14d4b664295e6b12e9b94202c5ade51a ON "carpool"."cp_booking" FOR UPDATE TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" USING ((TRUE)) WITH CHECK ((TRUE))','DROP POLICY IF EXISTS policy_14d4b664295e6b12e9b94202c5ade51a ON "carpool"."cp_booking"','GRANT UPDATE ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce"','REVOKE UPDATE ON TABLE "carpool"."cp_booking" FROM "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('3633dd8f77cb5c636a3788d4b2939f6d','p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce','carpool','cp_booking','28aa70ff523c2e04d6f72a7243fc91ce','policy_3633dd8f77cb5c636a3788d4b2939f6d','DELETE',false,'CREATE POLICY policy_3633dd8f77cb5c636a3788d4b2939f6d ON "carpool"."cp_booking" FOR DELETE TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" USING ((TRUE))','DROP POLICY IF EXISTS policy_3633dd8f77cb5c636a3788d4b2939f6d ON "carpool"."cp_booking"','GRANT DELETE ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce"','REVOKE DELETE ON TABLE "carpool"."cp_booking" FROM "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('e4c79be321bdba8292e469965392c37b','p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3','carpool','cp_booking','6fca2f9fb0a430ab9a73ea2664d7e4a3','policy_e4c79be321bdba8292e469965392c37b','SELECT',false,'CREATE POLICY policy_e4c79be321bdba8292e469965392c37b ON "carpool"."cp_booking" FOR SELECT TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" USING ((passenger_no = (session_variable(''USER/user/username'')::varchar)))','DROP POLICY IF EXISTS policy_e4c79be321bdba8292e469965392c37b ON "carpool"."cp_booking"','GRANT SELECT ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3"','REVOKE SELECT ON TABLE "carpool"."cp_booking" FROM "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('ee5241b86d27e3704b6ab573b634be28','p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3','carpool','cp_booking','6fca2f9fb0a430ab9a73ea2664d7e4a3','policy_ee5241b86d27e3704b6ab573b634be28','INSERT',false,'CREATE POLICY policy_ee5241b86d27e3704b6ab573b634be28 ON "carpool"."cp_booking" FOR INSERT TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" WITH CHECK ((passenger_no = (session_variable(''USER/user/username'')::varchar)))','DROP POLICY IF EXISTS policy_ee5241b86d27e3704b6ab573b634be28 ON "carpool"."cp_booking"','GRANT INSERT ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3"','REVOKE INSERT ON TABLE "carpool"."cp_booking" FROM "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('0c6990a5a1e44e2148410e7bff9072c0','p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3','carpool','cp_booking','6fca2f9fb0a430ab9a73ea2664d7e4a3','policy_0c6990a5a1e44e2148410e7bff9072c0','UPDATE',false,'CREATE POLICY policy_0c6990a5a1e44e2148410e7bff9072c0 ON "carpool"."cp_booking" FOR UPDATE TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" USING ((passenger_no = (session_variable(''USER/user/username'')::varchar))) WITH CHECK ((passenger_no = (session_variable(''USER/user/username'')::varchar)))','DROP POLICY IF EXISTS policy_0c6990a5a1e44e2148410e7bff9072c0 ON "carpool"."cp_booking"','GRANT UPDATE ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3"','REVOKE UPDATE ON TABLE "carpool"."cp_booking" FROM "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('4ade168c639165f12c8ad8ccdfa098af','p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3','carpool','cp_booking','6fca2f9fb0a430ab9a73ea2664d7e4a3','policy_4ade168c639165f12c8ad8ccdfa098af','DELETE',false,'CREATE POLICY policy_4ade168c639165f12c8ad8ccdfa098af ON "carpool"."cp_booking" FOR DELETE TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" USING ((passenger_no = (session_variable(''USER/user/username'')::varchar)))','DROP POLICY IF EXISTS policy_4ade168c639165f12c8ad8ccdfa098af ON "carpool"."cp_booking"','GRANT DELETE ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3"','REVOKE DELETE ON TABLE "carpool"."cp_booking" FROM "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_role_policy" ("id","role_id","policy_id","create_by","create_time","dept_id","module_id") VALUES ('22f8e03e91e54da74d48578544701b3f','4fc4d87dcab3488cb3d7487a58928af3','28aa70ff523c2e04d6f72a7243fc91ce','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_policy" ("id","role_id","policy_id","create_by","create_time","dept_id","module_id") VALUES ('0a105a4a71c0e3e27195eb95073631a2','4fc4d87dcab3488cb3d7487a58928af2','28aa70ff523c2e04d6f72a7243fc91ce','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_policy" ("id","role_id","policy_id","create_by","create_time","dept_id","module_id") VALUES ('5c6a6260d9251739dc8165424e748326','98563a9ab5fc98863d5045c0e30b2788','6fca2f9fb0a430ab9a73ea2664d7e4a3','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_policy" ("id","code","name","enabled","create_by","create_time","dept_id","module_id","tenant_id","parent_id","obj_type","sort_num") VALUES ('26f46255f1abe5f644b3d94de698a066','cp_dispute','违约申诉仲裁表',0,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','10','dir',2);
INSERT INTO "carpool"."kesplus_module_policy" ("id","code","name","db_role_code","description","enabled","tables","create_by","create_time","dept_id","module_id","tenant_id","parent_id","obj_type","sort_num") VALUES ('e431e2a614d2ee17e8ae58680b2dffeb','all','所有数据','p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb','管理员查看全部数据',1,'[{"tableId": "9ae8d70f7efd21c251146817919313a3", "authType": ["SELECT", "INSERT", "UPDATE", "DELETE"], "tableName": "cp_dispute", "authColumn": [], "columnFlag": false, "schemaName": "carpool"}]'::jsonb,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','26f46255f1abe5f644b3d94de698a066','obj',1);
INSERT INTO "carpool"."kesplus_module_policy" ("id","code","name","db_role_code","description","enabled","params","tables","create_by","create_time","dept_id","module_id","tenant_id","parent_id","obj_type","sort_num") VALUES ('80485be9c5f3a15ef420f34c056873d7','self','仅本人相关申诉','p:carpoolweb:80485be9c5f3a15ef420f34c056873d7','仅本人相关申诉',1,'[{"id": "u1", "code": "CURRENT_USERNAME", "name": "CURRENT_USERNAME", "title": "当前登录学号/用户名", "dataType": "varchar", "variablePath": "USER/user/username"}]'::jsonb,'[{"tableId": "9ae8d70f7efd21c251146817919313a3", "authType": ["SELECT", "INSERT"], "tableName": "cp_dispute", "authColumn": [], "columnFlag": false, "schemaName": "carpool", "authExpression": "(reporter_no = #CURRENT_USERNAME# OR target_no = #CURRENT_USERNAME#)"}]'::jsonb,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','26f46255f1abe5f644b3d94de698a066','obj',2);
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('93c5b3bb7fedd71370e7d0a5ab1c7fad','p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb','carpool','cp_dispute','e431e2a614d2ee17e8ae58680b2dffeb','policy_93c5b3bb7fedd71370e7d0a5ab1c7fad','SELECT',false,'CREATE POLICY policy_93c5b3bb7fedd71370e7d0a5ab1c7fad ON "carpool"."cp_dispute" FOR SELECT TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" USING ((TRUE))','DROP POLICY IF EXISTS policy_93c5b3bb7fedd71370e7d0a5ab1c7fad ON "carpool"."cp_dispute"','GRANT SELECT ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb"','REVOKE SELECT ON TABLE "carpool"."cp_dispute" FROM "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('0d7e69b869f848f4856595e4f36ae170','p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb','carpool','cp_dispute','e431e2a614d2ee17e8ae58680b2dffeb','policy_0d7e69b869f848f4856595e4f36ae170','INSERT',false,'CREATE POLICY policy_0d7e69b869f848f4856595e4f36ae170 ON "carpool"."cp_dispute" FOR INSERT TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" WITH CHECK ((TRUE))','DROP POLICY IF EXISTS policy_0d7e69b869f848f4856595e4f36ae170 ON "carpool"."cp_dispute"','GRANT INSERT ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb"','REVOKE INSERT ON TABLE "carpool"."cp_dispute" FROM "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('d53c26d60bb51d67d3792bae59eec81c','p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb','carpool','cp_dispute','e431e2a614d2ee17e8ae58680b2dffeb','policy_d53c26d60bb51d67d3792bae59eec81c','UPDATE',false,'CREATE POLICY policy_d53c26d60bb51d67d3792bae59eec81c ON "carpool"."cp_dispute" FOR UPDATE TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" USING ((TRUE)) WITH CHECK ((TRUE))','DROP POLICY IF EXISTS policy_d53c26d60bb51d67d3792bae59eec81c ON "carpool"."cp_dispute"','GRANT UPDATE ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb"','REVOKE UPDATE ON TABLE "carpool"."cp_dispute" FROM "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('ada426def09bcbbfe54ae064fe030fd7','p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb','carpool','cp_dispute','e431e2a614d2ee17e8ae58680b2dffeb','policy_ada426def09bcbbfe54ae064fe030fd7','DELETE',false,'CREATE POLICY policy_ada426def09bcbbfe54ae064fe030fd7 ON "carpool"."cp_dispute" FOR DELETE TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" USING ((TRUE))','DROP POLICY IF EXISTS policy_ada426def09bcbbfe54ae064fe030fd7 ON "carpool"."cp_dispute"','GRANT DELETE ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb"','REVOKE DELETE ON TABLE "carpool"."cp_dispute" FROM "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('f5d1e378010a918c3d86a234285a102a','p:carpoolweb:80485be9c5f3a15ef420f34c056873d7','carpool','cp_dispute','80485be9c5f3a15ef420f34c056873d7','policy_f5d1e378010a918c3d86a234285a102a','SELECT',false,'CREATE POLICY policy_f5d1e378010a918c3d86a234285a102a ON "carpool"."cp_dispute" FOR SELECT TO "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7" USING (((reporter_no = (session_variable(''USER/user/username'')::varchar) OR target_no = (session_variable(''USER/user/username'')::varchar))))','DROP POLICY IF EXISTS policy_f5d1e378010a918c3d86a234285a102a ON "carpool"."cp_dispute"','GRANT SELECT ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7"','REVOKE SELECT ON TABLE "carpool"."cp_dispute" FROM "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('8560cbf289afbfa544f825015b33891d','p:carpoolweb:80485be9c5f3a15ef420f34c056873d7','carpool','cp_dispute','80485be9c5f3a15ef420f34c056873d7','policy_8560cbf289afbfa544f825015b33891d','INSERT',false,'CREATE POLICY policy_8560cbf289afbfa544f825015b33891d ON "carpool"."cp_dispute" FOR INSERT TO "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7" WITH CHECK ((reporter_no = (session_variable(''USER/user/username'')::varchar)))','DROP POLICY IF EXISTS policy_8560cbf289afbfa544f825015b33891d ON "carpool"."cp_dispute"','GRANT INSERT ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7"','REVOKE INSERT ON TABLE "carpool"."cp_dispute" FROM "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_role_policy" ("id","role_id","policy_id","create_by","create_time","dept_id","module_id") VALUES ('8b9a72bff29fb2997087bf854ca78dc9','4fc4d87dcab3488cb3d7487a58928af3','e431e2a614d2ee17e8ae58680b2dffeb','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_policy" ("id","role_id","policy_id","create_by","create_time","dept_id","module_id") VALUES ('430a8145d90eaff19286973d85027e88','4fc4d87dcab3488cb3d7487a58928af2','e431e2a614d2ee17e8ae58680b2dffeb','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_policy" ("id","role_id","policy_id","create_by","create_time","dept_id","module_id") VALUES ('08d0809cb28c7fdad31e0035b12e85c8','98563a9ab5fc98863d5045c0e30b2788','80485be9c5f3a15ef420f34c056873d7','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_policy" ("id","code","name","enabled","create_by","create_time","dept_id","module_id","tenant_id","parent_id","obj_type","sort_num") VALUES ('d38ed1a4913ce2c46cff3d32de37a6f5','cp_credit_log','信用变动流水表',0,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','10','dir',3);
INSERT INTO "carpool"."kesplus_module_policy" ("id","code","name","db_role_code","description","enabled","tables","create_by","create_time","dept_id","module_id","tenant_id","parent_id","obj_type","sort_num") VALUES ('1432e1219d6ca15af94319e63016ff3e','all','所有数据','p:carpoolweb:1432e1219d6ca15af94319e63016ff3e','管理员查看全部数据',1,'[{"tableId": "ba024715fa2d6612b39400fb14cd38e2", "authType": ["SELECT", "INSERT", "UPDATE", "DELETE"], "tableName": "cp_credit_log", "authColumn": [], "columnFlag": false, "schemaName": "carpool"}]'::jsonb,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','d38ed1a4913ce2c46cff3d32de37a6f5','obj',1);
INSERT INTO "carpool"."kesplus_module_policy" ("id","code","name","db_role_code","description","enabled","params","tables","create_by","create_time","dept_id","module_id","tenant_id","parent_id","obj_type","sort_num") VALUES ('fee57196ec89b764d7def05e228e7800','self','仅本人信用流水','p:carpoolweb:fee57196ec89b764d7def05e228e7800','仅本人信用流水',1,'[{"id": "u1", "code": "CURRENT_USERNAME", "name": "CURRENT_USERNAME", "title": "当前登录学号/用户名", "dataType": "varchar", "variablePath": "USER/user/username"}]'::jsonb,'[{"tableId": "ba024715fa2d6612b39400fb14cd38e2", "authType": ["SELECT"], "tableName": "cp_credit_log", "authColumn": [], "columnFlag": false, "schemaName": "carpool", "authExpression": "student_no = session_variable(''USER/user/username'')::varchar"}]'::jsonb,'d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0','d38ed1a4913ce2c46cff3d32de37a6f5','obj',2);
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('79e42cde12ae4259da9c7335d50cdad5','p:carpoolweb:1432e1219d6ca15af94319e63016ff3e','carpool','cp_credit_log','1432e1219d6ca15af94319e63016ff3e','policy_79e42cde12ae4259da9c7335d50cdad5','SELECT',false,'CREATE POLICY policy_79e42cde12ae4259da9c7335d50cdad5 ON "carpool"."cp_credit_log" FOR SELECT TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" USING ((TRUE))','DROP POLICY IF EXISTS policy_79e42cde12ae4259da9c7335d50cdad5 ON "carpool"."cp_credit_log"','GRANT SELECT ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e"','REVOKE SELECT ON TABLE "carpool"."cp_credit_log" FROM "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('bd022ca4c0c14219321e3d19f4ae3e8d','p:carpoolweb:1432e1219d6ca15af94319e63016ff3e','carpool','cp_credit_log','1432e1219d6ca15af94319e63016ff3e','policy_bd022ca4c0c14219321e3d19f4ae3e8d','INSERT',false,'CREATE POLICY policy_bd022ca4c0c14219321e3d19f4ae3e8d ON "carpool"."cp_credit_log" FOR INSERT TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" WITH CHECK ((TRUE))','DROP POLICY IF EXISTS policy_bd022ca4c0c14219321e3d19f4ae3e8d ON "carpool"."cp_credit_log"','GRANT INSERT ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e"','REVOKE INSERT ON TABLE "carpool"."cp_credit_log" FROM "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('ef3fac0e5dc4c10a6187a1f414d85e27','p:carpoolweb:1432e1219d6ca15af94319e63016ff3e','carpool','cp_credit_log','1432e1219d6ca15af94319e63016ff3e','policy_ef3fac0e5dc4c10a6187a1f414d85e27','UPDATE',false,'CREATE POLICY policy_ef3fac0e5dc4c10a6187a1f414d85e27 ON "carpool"."cp_credit_log" FOR UPDATE TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" USING ((TRUE)) WITH CHECK ((TRUE))','DROP POLICY IF EXISTS policy_ef3fac0e5dc4c10a6187a1f414d85e27 ON "carpool"."cp_credit_log"','GRANT UPDATE ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e"','REVOKE UPDATE ON TABLE "carpool"."cp_credit_log" FROM "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('f1157c2af8c33890794037f9bb5523de','p:carpoolweb:1432e1219d6ca15af94319e63016ff3e','carpool','cp_credit_log','1432e1219d6ca15af94319e63016ff3e','policy_f1157c2af8c33890794037f9bb5523de','DELETE',false,'CREATE POLICY policy_f1157c2af8c33890794037f9bb5523de ON "carpool"."cp_credit_log" FOR DELETE TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" USING ((TRUE))','DROP POLICY IF EXISTS policy_f1157c2af8c33890794037f9bb5523de ON "carpool"."cp_credit_log"','GRANT DELETE ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e"','REVOKE DELETE ON TABLE "carpool"."cp_credit_log" FROM "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_policy_db" ("id","db_role_code","schema_name","table_name","policy_id","policy_name","auth_type","column_flag","create_policy","drop_policy","grant_auth","revoke_auth","create_by","create_time","dept_id","module_id","tenant_id") VALUES ('f752ae74aa68ac773caddeb6010c572c','p:carpoolweb:fee57196ec89b764d7def05e228e7800','carpool','cp_credit_log','fee57196ec89b764d7def05e228e7800','policy_f752ae74aa68ac773caddeb6010c572c','SELECT',false,'CREATE POLICY policy_f752ae74aa68ac773caddeb6010c572c ON "carpool"."cp_credit_log" FOR SELECT TO "p:carpoolweb:fee57196ec89b764d7def05e228e7800" USING ((student_no = (session_variable(''USER/user/username'')::varchar)))','DROP POLICY IF EXISTS policy_f752ae74aa68ac773caddeb6010c572c ON "carpool"."cp_credit_log"','GRANT SELECT ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:fee57196ec89b764d7def05e228e7800"','REVOKE SELECT ON TABLE "carpool"."cp_credit_log" FROM "p:carpoolweb:fee57196ec89b764d7def05e228e7800"','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f','0');
INSERT INTO "carpool"."kesplus_module_role_policy" ("id","role_id","policy_id","create_by","create_time","dept_id","module_id") VALUES ('1b667a32078f3b860d7a0db8953006f1','4fc4d87dcab3488cb3d7487a58928af3','1432e1219d6ca15af94319e63016ff3e','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_policy" ("id","role_id","policy_id","create_by","create_time","dept_id","module_id") VALUES ('ea0f790f60e98481cf0a785509cae4ea','4fc4d87dcab3488cb3d7487a58928af2','1432e1219d6ca15af94319e63016ff3e','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');
INSERT INTO "carpool"."kesplus_module_role_policy" ("id","role_id","policy_id","create_by","create_time","dept_id","module_id") VALUES ('084d93e379442e9b1438f43cf46ee11b','98563a9ab5fc98863d5045c0e30b2788','fee57196ec89b764d7def05e228e7800','d3be6f8f88f24a8b8938a8bff84cbf5b',CURRENT_TIMESTAMP,'0','881bf3a9ef464d4e833cb667f4ead97f');

-- 9b. 执行真实数据库角色、授权与 RLS 策略 DDL
DO $$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'r:carpoolweb:student') THEN
        CREATE ROLE "r:carpoolweb:student" NOLOGIN;
    END IF;
END $$;
GRANT "r:carpoolweb:student" TO "r:kes_plus:carpoolweb:access";
GRANT USAGE ON SCHEMA "base", "carpool" TO "r:kes_plus:carpoolweb:base";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA "base", "carpool" TO "r:kes_plus:carpoolweb:base";
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA "base", "carpool" TO "r:kes_plus:carpoolweb:base";
GRANT EXECUTE ON ALL PROCEDURES IN SCHEMA "base", "carpool" TO "r:kes_plus:carpoolweb:base";
DO $$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce') THEN CREATE ROLE "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" NOLOGIN; END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3') THEN CREATE ROLE "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" NOLOGIN; END IF;
END $$;
GRANT "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" TO "r:carpoolweb:developmentRole", "r:carpoolweb:appAdmin", "r:kes_plus:carpoolweb:developer", "u:carpoolweb:admin:c4ca4238", "r:kes_plus:carpoolweb:access";
GRANT "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" TO "r:carpoolweb:student", "r:kes_plus:carpoolweb:access";
ALTER TABLE "carpool"."cp_booking" ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS policy_dbfcabc6cb1a3400566ac6a7e2c5bfd1 ON "carpool"."cp_booking";
CREATE POLICY policy_dbfcabc6cb1a3400566ac6a7e2c5bfd1 ON "carpool"."cp_booking" FOR SELECT TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" USING ((TRUE));
GRANT SELECT ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce";
DROP POLICY IF EXISTS policy_ee0813461d9f174a572b04fd36b96c22 ON "carpool"."cp_booking";
CREATE POLICY policy_ee0813461d9f174a572b04fd36b96c22 ON "carpool"."cp_booking" FOR INSERT TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" WITH CHECK ((TRUE));
GRANT INSERT ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce";
DROP POLICY IF EXISTS policy_14d4b664295e6b12e9b94202c5ade51a ON "carpool"."cp_booking";
CREATE POLICY policy_14d4b664295e6b12e9b94202c5ade51a ON "carpool"."cp_booking" FOR UPDATE TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" USING ((TRUE)) WITH CHECK ((TRUE));
GRANT UPDATE ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce";
DROP POLICY IF EXISTS policy_3633dd8f77cb5c636a3788d4b2939f6d ON "carpool"."cp_booking";
CREATE POLICY policy_3633dd8f77cb5c636a3788d4b2939f6d ON "carpool"."cp_booking" FOR DELETE TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce" USING ((TRUE));
GRANT DELETE ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:28aa70ff523c2e04d6f72a7243fc91ce";
DROP POLICY IF EXISTS policy_e4c79be321bdba8292e469965392c37b ON "carpool"."cp_booking";
CREATE POLICY policy_e4c79be321bdba8292e469965392c37b ON "carpool"."cp_booking" FOR SELECT TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" USING ((passenger_no = (session_variable('USER/user/username')::varchar)));
GRANT SELECT ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3";
DROP POLICY IF EXISTS policy_ee5241b86d27e3704b6ab573b634be28 ON "carpool"."cp_booking";
CREATE POLICY policy_ee5241b86d27e3704b6ab573b634be28 ON "carpool"."cp_booking" FOR INSERT TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" WITH CHECK ((passenger_no = (session_variable('USER/user/username')::varchar)));
GRANT INSERT ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3";
DROP POLICY IF EXISTS policy_0c6990a5a1e44e2148410e7bff9072c0 ON "carpool"."cp_booking";
CREATE POLICY policy_0c6990a5a1e44e2148410e7bff9072c0 ON "carpool"."cp_booking" FOR UPDATE TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" USING ((passenger_no = (session_variable('USER/user/username')::varchar))) WITH CHECK ((passenger_no = (session_variable('USER/user/username')::varchar)));
GRANT UPDATE ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3";
DROP POLICY IF EXISTS policy_4ade168c639165f12c8ad8ccdfa098af ON "carpool"."cp_booking";
CREATE POLICY policy_4ade168c639165f12c8ad8ccdfa098af ON "carpool"."cp_booking" FOR DELETE TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3" USING ((passenger_no = (session_variable('USER/user/username')::varchar)));
GRANT DELETE ON TABLE "carpool"."cp_booking" TO "p:carpoolweb:6fca2f9fb0a430ab9a73ea2664d7e4a3";
DO $$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb') THEN CREATE ROLE "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" NOLOGIN; END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'p:carpoolweb:80485be9c5f3a15ef420f34c056873d7') THEN CREATE ROLE "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7" NOLOGIN; END IF;
END $$;
GRANT "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" TO "r:carpoolweb:developmentRole", "r:carpoolweb:appAdmin", "r:kes_plus:carpoolweb:developer", "u:carpoolweb:admin:c4ca4238", "r:kes_plus:carpoolweb:access";
GRANT "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7" TO "r:carpoolweb:student", "r:kes_plus:carpoolweb:access";
ALTER TABLE "carpool"."cp_dispute" ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS policy_93c5b3bb7fedd71370e7d0a5ab1c7fad ON "carpool"."cp_dispute";
CREATE POLICY policy_93c5b3bb7fedd71370e7d0a5ab1c7fad ON "carpool"."cp_dispute" FOR SELECT TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" USING ((TRUE));
GRANT SELECT ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb";
DROP POLICY IF EXISTS policy_0d7e69b869f848f4856595e4f36ae170 ON "carpool"."cp_dispute";
CREATE POLICY policy_0d7e69b869f848f4856595e4f36ae170 ON "carpool"."cp_dispute" FOR INSERT TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" WITH CHECK ((TRUE));
GRANT INSERT ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb";
DROP POLICY IF EXISTS policy_d53c26d60bb51d67d3792bae59eec81c ON "carpool"."cp_dispute";
CREATE POLICY policy_d53c26d60bb51d67d3792bae59eec81c ON "carpool"."cp_dispute" FOR UPDATE TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" USING ((TRUE)) WITH CHECK ((TRUE));
GRANT UPDATE ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb";
DROP POLICY IF EXISTS policy_ada426def09bcbbfe54ae064fe030fd7 ON "carpool"."cp_dispute";
CREATE POLICY policy_ada426def09bcbbfe54ae064fe030fd7 ON "carpool"."cp_dispute" FOR DELETE TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb" USING ((TRUE));
GRANT DELETE ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:e431e2a614d2ee17e8ae58680b2dffeb";
DROP POLICY IF EXISTS policy_f5d1e378010a918c3d86a234285a102a ON "carpool"."cp_dispute";
CREATE POLICY policy_f5d1e378010a918c3d86a234285a102a ON "carpool"."cp_dispute" FOR SELECT TO "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7" USING (((reporter_no = (session_variable('USER/user/username')::varchar) OR target_no = (session_variable('USER/user/username')::varchar))));
GRANT SELECT ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7";
DROP POLICY IF EXISTS policy_8560cbf289afbfa544f825015b33891d ON "carpool"."cp_dispute";
CREATE POLICY policy_8560cbf289afbfa544f825015b33891d ON "carpool"."cp_dispute" FOR INSERT TO "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7" WITH CHECK ((reporter_no = (session_variable('USER/user/username')::varchar)));
GRANT INSERT ON TABLE "carpool"."cp_dispute" TO "p:carpoolweb:80485be9c5f3a15ef420f34c056873d7";
DO $$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'p:carpoolweb:1432e1219d6ca15af94319e63016ff3e') THEN CREATE ROLE "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" NOLOGIN; END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'p:carpoolweb:fee57196ec89b764d7def05e228e7800') THEN CREATE ROLE "p:carpoolweb:fee57196ec89b764d7def05e228e7800" NOLOGIN; END IF;
END $$;
GRANT "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" TO "r:carpoolweb:developmentRole", "r:carpoolweb:appAdmin", "r:kes_plus:carpoolweb:developer", "u:carpoolweb:admin:c4ca4238", "r:kes_plus:carpoolweb:access";
GRANT "p:carpoolweb:fee57196ec89b764d7def05e228e7800" TO "r:carpoolweb:student", "r:kes_plus:carpoolweb:access";
ALTER TABLE "carpool"."cp_credit_log" ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS policy_79e42cde12ae4259da9c7335d50cdad5 ON "carpool"."cp_credit_log";
CREATE POLICY policy_79e42cde12ae4259da9c7335d50cdad5 ON "carpool"."cp_credit_log" FOR SELECT TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" USING ((TRUE));
GRANT SELECT ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e";
DROP POLICY IF EXISTS policy_bd022ca4c0c14219321e3d19f4ae3e8d ON "carpool"."cp_credit_log";
CREATE POLICY policy_bd022ca4c0c14219321e3d19f4ae3e8d ON "carpool"."cp_credit_log" FOR INSERT TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" WITH CHECK ((TRUE));
GRANT INSERT ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e";
DROP POLICY IF EXISTS policy_ef3fac0e5dc4c10a6187a1f414d85e27 ON "carpool"."cp_credit_log";
CREATE POLICY policy_ef3fac0e5dc4c10a6187a1f414d85e27 ON "carpool"."cp_credit_log" FOR UPDATE TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" USING ((TRUE)) WITH CHECK ((TRUE));
GRANT UPDATE ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e";
DROP POLICY IF EXISTS policy_f1157c2af8c33890794037f9bb5523de ON "carpool"."cp_credit_log";
CREATE POLICY policy_f1157c2af8c33890794037f9bb5523de ON "carpool"."cp_credit_log" FOR DELETE TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e" USING ((TRUE));
GRANT DELETE ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:1432e1219d6ca15af94319e63016ff3e";
DROP POLICY IF EXISTS policy_f752ae74aa68ac773caddeb6010c572c ON "carpool"."cp_credit_log";
CREATE POLICY policy_f752ae74aa68ac773caddeb6010c572c ON "carpool"."cp_credit_log" FOR SELECT TO "p:carpoolweb:fee57196ec89b764d7def05e228e7800" USING ((student_no = (session_variable('USER/user/username')::varchar)));
GRANT SELECT ON TABLE "carpool"."cp_credit_log" TO "p:carpoolweb:fee57196ec89b764d7def05e228e7800";

-- 10. 清理平台用户缓存，确保权限即时生效
DELETE FROM "kesplus_platform"."kesplus_sys_cache" WHERE "cache_type" = 'USER';

COMMIT;
