-- ============================================================
-- 《校园高频拼车与信用履约系统》 - 可编程对象 (KingbaseES V9)
-- 包含: 1个标量函数 + 2个视图 + 1个存储过程 + 4个JSONB业务函数 + 6个单事件触发器
-- 使用 $$ ... $$ LANGUAGE plsql 兼容 ksql / KStudio / JDBC / KES Plus
-- ============================================================

-- ------------------------------------------------------------
-- 1. 标量函数: fn_calc_avg_price_num(p_trip_code)
--    根据预估总价与当前已占座人数(total_seats - remain_seats，至少按1人计)计算实时人均费用
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION "carpool"."fn_calc_avg_price_num"(p_trip_code varchar)
RETURNS numeric AS $$
DECLARE
    v_fee       numeric(8,2);
    v_total     integer;
    v_remain    integer;
    v_occupied  integer;
BEGIN
    SELECT "est_total_fee", "total_seats", "remain_seats"
      INTO v_fee, v_total, v_remain
      FROM "carpool"."cp_trip"
     WHERE "trip_code" = p_trip_code;

    IF v_fee IS NULL THEN
        RETURN NULL;
    END IF;

    v_occupied := GREATEST(v_total - v_remain, 1);
    RETURN ROUND(v_fee / v_occupied, 2);
END;
$$ LANGUAGE plsql;

-- ------------------------------------------------------------
-- 2. 视图 1: v_trip_hall (拼车大厅综合视图)
--    关联起终点中文名、发起人姓名与信用分、实时人均预估价
-- ------------------------------------------------------------
CREATE OR REPLACE VIEW "carpool"."v_trip_hall" AS
SELECT
    t."id",
    t."trip_code",
    t."creator_no",
    s."student_name"  AS "creator_name",
    s."credit_score"  AS "creator_credit",
    t."start_loc_code",
    l1."loc_name"     AS "start_loc_name",
    t."dest_loc_code",
    l2."loc_name"     AS "dest_loc_name",
    t."depart_time",
    t."total_seats",
    t."remain_seats",
    (t."total_seats" - t."remain_seats") AS "occupied_seats",
    t."est_total_fee",
    "carpool"."fn_calc_avg_price_num"(t."trip_code") AS "avg_price",
    t."trip_status",
    t."remark",
    t."created_at"
FROM "carpool"."cp_trip" t
JOIN "base"."cp_location" l1 ON t."start_loc_code" = l1."loc_code"
JOIN "base"."cp_location" l2 ON t."dest_loc_code"  = l2."loc_code"
JOIN "base"."cp_student"  s  ON t."creator_no"     = s."student_no";

-- ------------------------------------------------------------
-- 3. 视图 2: v_route_stats (路线与时段统计视图)
--    按"起终点路线"与"出发小时段"聚合车次总数、成团数、成团率与平均人均费用
-- ------------------------------------------------------------
CREATE OR REPLACE VIEW "carpool"."v_route_stats" AS
SELECT
    (l1."loc_name" || ' → ' || l2."loc_name") AS "route_name",
    t."start_loc_code",
    t."dest_loc_code",
    EXTRACT(HOUR FROM t."depart_time")::integer AS "depart_hour",
    COUNT(*)::integer AS "trip_count",
    SUM(CASE WHEN t."trip_status" IN ('FULL', 'COMPLETED') THEN 1 ELSE 0 END)::integer AS "formed_count",
    ROUND(
        SUM(CASE WHEN t."trip_status" IN ('FULL', 'COMPLETED') THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(*), 0),
        1
    ) AS "form_rate",
    ROUND(AVG("carpool"."fn_calc_avg_price_num"(t."trip_code")), 2) AS "avg_per_person"
FROM "carpool"."cp_trip" t
JOIN "base"."cp_location" l1 ON t."start_loc_code" = l1."loc_code"
JOIN "base"."cp_location" l2 ON t."dest_loc_code"  = l2."loc_code"
GROUP BY l1."loc_name", l2."loc_name", t."start_loc_code", t."dest_loc_code", EXTRACT(HOUR FROM t."depart_time");

-- ------------------------------------------------------------
-- 4. 存储过程: sp_close_expired_trips(OUT p_closed_count)
--    批量扫描已过出发时间且仍为 OPEN/FULL 的车次，自动归档为 EXPIRED
-- ------------------------------------------------------------
CREATE OR REPLACE PROCEDURE "carpool"."sp_close_expired_trips"(OUT p_closed_count integer)
AS $$
BEGIN
    UPDATE "carpool"."cp_trip"
       SET "trip_status" = 'EXPIRED'
     WHERE "depart_time" < CURRENT_TIMESTAMP
       AND "trip_status" IN ('OPEN', 'FULL');

    GET DIAGNOSTICS p_closed_count = ROW_COUNT;
END;
$$ LANGUAGE plsql;

-- ------------------------------------------------------------
-- 5. 触发器函数与触发器 1 & 2: 信用风控拦截 (BEFORE INSERT)
--    信用分低于 60 分时抛出异常，拦截发起行程或占座操作
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION "carpool"."tf_credit_guard_trip"()
RETURNS trigger AS $$
DECLARE
    v_credit integer;
    v_name   varchar(32);
BEGIN
    SELECT "credit_score", "student_name"
      INTO v_credit, v_name
      FROM "base"."cp_student"
     WHERE "student_no" = NEW."creator_no";

    IF v_credit IS NULL THEN
        RAISE EXCEPTION '发起人学号 % 不存在于学生档案中', NEW."creator_no";
    END IF;

    IF v_credit < 60 THEN
        RAISE EXCEPTION '用户 % (信用分 %) 低于 60 分，已被限制发起拼车行程', v_name, v_credit;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plsql;

DROP TRIGGER IF EXISTS "trg_credit_guard_trip" ON "carpool"."cp_trip";
CREATE TRIGGER "trg_credit_guard_trip"
BEFORE INSERT ON "carpool"."cp_trip"
FOR EACH ROW
EXECUTE FUNCTION "carpool"."tf_credit_guard_trip"();

CREATE OR REPLACE FUNCTION "carpool"."tf_credit_guard_booking"()
RETURNS trigger AS $$
DECLARE
    v_credit integer;
    v_name   varchar(32);
    v_remain integer;
    v_status varchar(16);
BEGIN
    SELECT "credit_score", "student_name"
      INTO v_credit, v_name
      FROM "base"."cp_student"
     WHERE "student_no" = NEW."passenger_no";

    IF v_credit IS NULL THEN
        RAISE EXCEPTION '乘车人学号 % 不存在于学生档案中', NEW."passenger_no";
    END IF;

    IF v_credit < 60 THEN
        RAISE EXCEPTION '用户 % (信用分 %) 低于 60 分，已被限制拼车占座', v_name, v_credit;
    END IF;

    IF NEW."booking_status" = 'CONFIRMED' THEN
        SELECT "remain_seats", "trip_status"
          INTO v_remain, v_status
          FROM "carpool"."cp_trip"
         WHERE "trip_code" = NEW."trip_code";

        IF v_status IS NULL THEN
            RAISE EXCEPTION '车次 % 不存在', NEW."trip_code";
        END IF;

        IF v_status <> 'OPEN' THEN
            RAISE EXCEPTION '车次 % 当前状态为 %，不可占座', NEW."trip_code", v_status;
        END IF;

        IF v_remain < NEW."seat_count" THEN
            RAISE EXCEPTION '车次 % 剩余空位不足 (剩余 %，申请 %)', NEW."trip_code", v_remain, NEW."seat_count";
        END IF;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plsql;

DROP TRIGGER IF EXISTS "trg_credit_guard_booking" ON "carpool"."cp_booking";
CREATE TRIGGER "trg_credit_guard_booking"
BEFORE INSERT ON "carpool"."cp_booking"
FOR EACH ROW
EXECUTE FUNCTION "carpool"."tf_credit_guard_booking"();

-- ------------------------------------------------------------
-- 6. 触发器函数与触发器 3 & 4: 占座余座与成团状态自动联动 (AFTER INSERT / UPDATE)
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION "carpool"."tf_booking_after_insert"()
RETURNS trigger AS $$
BEGIN
    IF NEW."booking_status" = 'CONFIRMED' THEN
        UPDATE "carpool"."cp_trip"
           SET "remain_seats" = "remain_seats" - NEW."seat_count",
               "trip_status"  = CASE WHEN ("remain_seats" - NEW."seat_count") = 0 THEN 'FULL' ELSE "trip_status" END
         WHERE "trip_code" = NEW."trip_code";
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plsql;

DROP TRIGGER IF EXISTS "trg_booking_after_insert" ON "carpool"."cp_booking";
CREATE TRIGGER "trg_booking_after_insert"
AFTER INSERT ON "carpool"."cp_booking"
FOR EACH ROW
EXECUTE FUNCTION "carpool"."tf_booking_after_insert"();

CREATE OR REPLACE FUNCTION "carpool"."tf_booking_after_update"()
RETURNS trigger AS $$
DECLARE
    v_remain integer;
    v_status varchar(16);
    v_credit integer;
    v_name   varchar(32);
BEGIN
    IF OLD."booking_status" = 'CONFIRMED' AND NEW."booking_status" = 'CANCELLED' THEN
        UPDATE "carpool"."cp_trip"
           SET "remain_seats" = LEAST("remain_seats" + OLD."seat_count", "total_seats"),
               "trip_status"  = CASE WHEN "trip_status" = 'FULL' THEN 'OPEN' ELSE "trip_status" END
         WHERE "trip_code" = NEW."trip_code";
    ELSIF OLD."booking_status" = 'CANCELLED' AND NEW."booking_status" = 'CONFIRMED' THEN
        -- 取消后重新占座同样要通过信用分与余座/状态双重校验
        SELECT "credit_score", "student_name"
          INTO v_credit, v_name
          FROM "base"."cp_student"
         WHERE "student_no" = NEW."passenger_no";

        IF v_credit IS NULL THEN
            RAISE EXCEPTION '乘车人学号 % 不存在于学生档案中', NEW."passenger_no";
        END IF;

        IF v_credit < 60 THEN
            RAISE EXCEPTION '用户 % (信用分 %) 低于 60 分，已被限制拼车占座', v_name, v_credit;
        END IF;

        SELECT "remain_seats", "trip_status"
          INTO v_remain, v_status
          FROM "carpool"."cp_trip"
         WHERE "trip_code" = NEW."trip_code";

        IF v_status <> 'OPEN' OR v_remain < NEW."seat_count" THEN
            RAISE EXCEPTION '车次 % 当前不可重新占座 (状态: %, 剩余: %)', NEW."trip_code", v_status, v_remain;
        END IF;

        UPDATE "carpool"."cp_trip"
           SET "remain_seats" = "remain_seats" - NEW."seat_count",
               "trip_status"  = CASE WHEN ("remain_seats" - NEW."seat_count") = 0 THEN 'FULL' ELSE "trip_status" END
         WHERE "trip_code" = NEW."trip_code";
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plsql;

DROP TRIGGER IF EXISTS "trg_booking_after_update" ON "carpool"."cp_booking";
CREATE TRIGGER "trg_booking_after_update"
AFTER UPDATE ON "carpool"."cp_booking"
FOR EACH ROW
EXECUTE FUNCTION "carpool"."tf_booking_after_update"();

-- ------------------------------------------------------------
-- 7. 触发器函数与触发器 5: 违约仲裁成立自动写入信用流水 (AFTER UPDATE)
--    信用分同步由 cp_credit_log 的 BEFORE INSERT 触发器统一完成，避免重复扣分
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION "carpool"."tf_dispute_after_update"()
RETURNS trigger AS $$
BEGIN
    IF OLD."dispute_status" = 'PENDING' AND NEW."dispute_status" = 'APPROVED' THEN
        -- 同一申诉单只记一次流水，防止状态回退后重复扣分
        IF NOT EXISTS (
            SELECT 1 FROM "carpool"."cp_credit_log" WHERE "dispute_code" = NEW."dispute_code"
        ) THEN
            INSERT INTO "carpool"."cp_credit_log" (
                "id", "dept_id", "module_code", "log_code",
                "student_no", "delta", "reason", "dispute_code", "created_at"
            ) VALUES (
                lower(sys_guid()),
                NEW."dept_id",
                'carpool',
                'LG-' || substr(lower(sys_guid()), 1, 10),
                NEW."target_no",
                -20,
                '违约仲裁成立：' || NEW."reason",
                NEW."dispute_code",
                CURRENT_TIMESTAMP
            );
        END IF;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plsql;

DROP TRIGGER IF EXISTS "trg_dispute_after_update" ON "carpool"."cp_dispute";
CREATE TRIGGER "trg_dispute_after_update"
AFTER UPDATE ON "carpool"."cp_dispute"
FOR EACH ROW
EXECUTE FUNCTION "carpool"."tf_dispute_after_update"();

-- ------------------------------------------------------------
-- 7b. 触发器函数与触发器 6: 信用流水自动同步信用分 (BEFORE INSERT)
--     任何入口写入 cp_credit_log（仲裁自动写入 / 管理员手工补录）都会原子更新
--     cp_student.credit_score，并联动 RESTRICTED / NORMAL 账号状态
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION "carpool"."tf_credit_log_sync"()
RETURNS trigger AS $$
DECLARE
    v_score integer;
BEGIN
    IF NEW."delta" IS NULL THEN
        RETURN NEW;
    END IF;

    SELECT "credit_score" INTO v_score
      FROM "base"."cp_student"
     WHERE "student_no" = NEW."student_no";

    IF v_score IS NULL THEN
        RAISE EXCEPTION '学生学号 % 不存在，无法写入信用流水', NEW."student_no";
    END IF;

    v_score := GREATEST(0, LEAST(100, v_score + NEW."delta"));

    UPDATE "base"."cp_student"
       SET "credit_score"   = v_score,
           "account_status" = CASE WHEN v_score < 60 THEN 'RESTRICTED' ELSE 'NORMAL' END
     WHERE "student_no" = NEW."student_no";

    RETURN NEW;
END;
$$ LANGUAGE plsql;

DROP TRIGGER IF EXISTS "trg_credit_log_sync" ON "carpool"."cp_credit_log";
CREATE TRIGGER "trg_credit_log_sync"
BEFORE INSERT ON "carpool"."cp_credit_log"
FOR EACH ROW
EXECUTE FUNCTION "carpool"."tf_credit_log_sync"();

-- ------------------------------------------------------------
-- 8. 自定义 JSONB RESTful 业务函数 (对应第 8.2 章加分项)
-- ------------------------------------------------------------

-- 8.1 实时算价预览: 计算"当前人均 vs 若你加入后最新人均费用"
CREATE OR REPLACE FUNCTION "carpool"."fn_calc_join_preview"(p_trip_code varchar)
RETURNS jsonb AS $$
DECLARE
    v_row           RECORD;
    v_cur_people    integer;
    v_cur_avg       numeric(10,2);
    v_after_people  integer;
    v_after_avg     numeric(10,2);
BEGIN
    SELECT * INTO v_row
      FROM "carpool"."v_trip_hall"
     WHERE "trip_code" = p_trip_code;

    IF NOT FOUND THEN
        RETURN jsonb_build_object('status', 'Failure', 'message', '未找到车次：' || COALESCE(p_trip_code, ''));
    END IF;

    v_cur_people   := GREATEST(v_row."total_seats" - v_row."remain_seats", 1);
    v_cur_avg      := ROUND(v_row."est_total_fee" / v_cur_people, 2);
    v_after_people := CASE WHEN v_row."remain_seats" > 0 THEN v_cur_people + 1 ELSE v_cur_people END;
    v_after_avg    := ROUND(v_row."est_total_fee" / v_after_people, 2);

    RETURN jsonb_build_object(
        'status',            'Success',
        'tripCode',          v_row."trip_code",
        'startLocName',      v_row."start_loc_name",
        'destLocName',       v_row."dest_loc_name",
        'departTime',        TO_CHAR(v_row."depart_time", 'YYYY-MM-DD HH24:MI'),
        'creatorName',       v_row."creator_name",
        'creatorCredit',     v_row."creator_credit",
        'estTotalFee',       v_row."est_total_fee",
        'totalSeats',        v_row."total_seats",
        'remainSeats',       v_row."remain_seats",
        'tripStatus',        v_row."trip_status",
        'currentPeople',     v_cur_people,
        'currentAvgPrice',   v_cur_avg,
        'afterJoinPeople',   v_after_people,
        'afterJoinAvgPrice', v_after_avg,
        'savingPerPerson',   (v_cur_avg - v_after_avg)
    );
END;
$$ LANGUAGE plsql;

-- 8.2 快捷占座接口: 支持新占座与取消后重占，异常友好封装为 JSONB
CREATE OR REPLACE FUNCTION "carpool"."fn_quick_join_trip"(p_payload jsonb)
RETURNS jsonb AS $$
DECLARE
    v_trip_code    varchar(32);
    v_passenger_no varchar(20);
    v_seat_count   integer;
    v_exist_id     varchar(32);
    v_exist_status varchar(16);
    v_preview      jsonb;
BEGIN
    v_trip_code    := p_payload->>'tripCode';
    v_passenger_no := p_payload->>'passengerNo';
    v_seat_count   := COALESCE((p_payload->>'seatCount')::integer, 1);

    IF v_trip_code IS NULL OR v_passenger_no IS NULL THEN
        RETURN jsonb_build_object('status', 'Failure', 'message', '缺少车次编号或乘车人学号');
    END IF;

    IF v_seat_count < 1 THEN
        RETURN jsonb_build_object('status', 'Failure', 'message', '占座数量至少为 1');
    END IF;

    SELECT "id", "booking_status"
      INTO v_exist_id, v_exist_status
      FROM "carpool"."cp_booking"
     WHERE "trip_code" = v_trip_code
       AND "passenger_no" = v_passenger_no;

    IF v_exist_id IS NOT NULL THEN
        IF v_exist_status = 'CONFIRMED' THEN
            RETURN jsonb_build_object('status', 'Failure', 'message', '您已占座该车次，请勿重复提交');
        ELSE
            UPDATE "carpool"."cp_booking"
               SET "booking_status" = 'CONFIRMED',
                   "seat_count"     = v_seat_count,
                   "joined_at"      = CURRENT_TIMESTAMP
             WHERE "id" = v_exist_id;
        END IF;
    ELSE
        INSERT INTO "carpool"."cp_booking" (
            "id", "dept_id", "module_code", "booking_code",
            "trip_code", "passenger_no", "seat_count", "booking_status", "joined_at"
        ) VALUES (
            lower(sys_guid()),
            '0',
            'carpool',
            'BK-' || substr(lower(sys_guid()), 1, 10),
            v_trip_code,
            v_passenger_no,
            v_seat_count,
            'CONFIRMED',
            CURRENT_TIMESTAMP
        );
    END IF;

    v_preview := "carpool"."fn_calc_join_preview"(v_trip_code);
    RETURN jsonb_build_object(
        'status',  'Success',
        'message', '占座成功！余座与人均费用已同步更新',
        'trip',    v_preview
    );
EXCEPTION WHEN OTHERS THEN
    RETURN jsonb_build_object('status', 'Failure', 'message', SQLERRM);
END;
$$ LANGUAGE plsql;

-- 8.3 看板与统计接口: 一次性返回 KPI、Top5 路线、小时趋势、状态分布与急拼卡片列表
CREATE OR REPLACE FUNCTION "carpool"."fn_get_dashboard_stats"()
RETURNS jsonb AS $$
DECLARE
    v_total_trips   integer;
    v_active_trips  integer;
    v_formed_trips  integer;
    v_form_rate     numeric(6,1);
    v_total_riders  integer;
    v_top_routes    jsonb;
    v_hour_series   jsonb;
    v_status_dist   jsonb;
    v_urgent_trips  jsonb;
BEGIN
    SELECT COUNT(*)::integer,
           SUM(CASE WHEN "trip_status" = 'OPEN' THEN 1 ELSE 0 END)::integer,
           SUM(CASE WHEN "trip_status" IN ('FULL', 'COMPLETED') THEN 1 ELSE 0 END)::integer,
           COALESCE(SUM("total_seats" - "remain_seats"), 0)::integer
      INTO v_total_trips, v_active_trips, v_formed_trips, v_total_riders
      FROM "carpool"."cp_trip";

    v_form_rate := COALESCE(ROUND(v_formed_trips * 100.0 / NULLIF(v_total_trips, 0), 1), 0);

    SELECT COALESCE(jsonb_agg(jsonb_build_object(
               'routeName', r."route_name",
               'tripCount', r."trip_count",
               'avgPrice',  r."avg_price"
           )), '[]'::jsonb)
      INTO v_top_routes
      FROM (
          SELECT "route_name",
                 SUM("trip_count")::integer AS "trip_count",
                 ROUND(AVG("avg_per_person"), 2) AS "avg_price"
            FROM "carpool"."v_route_stats"
           GROUP BY "route_name"
           ORDER BY "trip_count" DESC, "route_name" ASC
           LIMIT 5
      ) r;

    SELECT COALESCE(jsonb_agg(jsonb_build_object(
               'hourLabel', LPAD(h."depart_hour"::text, 2, '0') || ':00',
               'tripCount', h."trip_count"
           ) ORDER BY h."depart_hour"), '[]'::jsonb)
      INTO v_hour_series
      FROM (
          SELECT "depart_hour", SUM("trip_count")::integer AS "trip_count"
            FROM "carpool"."v_route_stats"
           GROUP BY "depart_hour"
      ) h;

    SELECT COALESCE(jsonb_agg(jsonb_build_object(
               'status', s."trip_status",
               'count',  s."cnt"
           )), '[]'::jsonb)
      INTO v_status_dist
      FROM (
          SELECT "trip_status", COUNT(*)::integer AS "cnt"
            FROM "carpool"."cp_trip"
           GROUP BY "trip_status"
           ORDER BY "cnt" DESC
      ) s;

    SELECT COALESCE(jsonb_agg(jsonb_build_object(
               'id',            u."id",
               'tripCode',      u."trip_code",
               'creatorNo',     u."creator_no",
               'creatorName',   u."creator_name",
               'creatorCredit', u."creator_credit",
               'startLocName',  u."start_loc_name",
               'destLocName',   u."dest_loc_name",
               'departTime',    TO_CHAR(u."depart_time", 'YYYY-MM-DD HH24:MI'),
               'totalSeats',    u."total_seats",
               'remainSeats',   u."remain_seats",
               'occupiedSeats', u."occupied_seats",
               'estTotalFee',   u."est_total_fee",
               'avgPrice',      u."avg_price",
               'tripStatus',    u."trip_status",
               'remark',        COALESCE(u."remark", '')
           )), '[]'::jsonb)
      INTO v_urgent_trips
      FROM (
          SELECT *
            FROM "carpool"."v_trip_hall"
           WHERE "trip_status" IN ('OPEN', 'FULL')
           ORDER BY "trip_status" DESC, "depart_time" ASC
           LIMIT 8
      ) u;

    RETURN jsonb_build_object(
        'status', 'Success',
        'kpi', jsonb_build_object(
            'totalTrips',   COALESCE(v_total_trips, 0),
            'activeTrips',  COALESCE(v_active_trips, 0),
            'formedTrips',  COALESCE(v_formed_trips, 0),
            'formRate',     v_form_rate,
            'totalRiders',  COALESCE(v_total_riders, 0)
        ),
        'topRoutes',   v_top_routes,
        'hourSeries',  v_hour_series,
        'statusDist',  v_status_dist,
        'urgentTrips', v_urgent_trips
    );
END;
$$ LANGUAGE plsql;

-- 8.4 调用存储过程清理过期车次的 JSONB 包装函数 (供前端按钮一键触发)
CREATE OR REPLACE FUNCTION "carpool"."fn_run_close_expired"()
RETURNS jsonb AS $$
DECLARE
    v_cnt integer := 0;
BEGIN
    CALL "carpool"."sp_close_expired_trips"(v_cnt);
    RETURN jsonb_build_object(
        'status',      'Success',
        'closedCount', v_cnt,
        'message',     CASE WHEN v_cnt > 0 THEN '已归档 ' || v_cnt || ' 条过期车次' ELSE '当前无过期车次需清理' END
    );
END;
$$ LANGUAGE plsql;
