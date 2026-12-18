-- ============================================================
-- 《校园高频拼车与信用履约系统》 - 数据库约束与触发器边界验证脚本
-- 注意: 仅在测试库运行，测试结束后会回滚或恢复状态
-- ============================================================

-- 用例 1: 种子数据触发器联动核验 (TR2026121707 原余座2，插入2条CONFIRMED后应为0且FULL)
SELECT trip_code, total_seats, remain_seats, trip_status, avg_price
  FROM "carpool"."v_trip_hall"
 WHERE trip_code IN ('TR2026121701', 'TR2026121707')
 ORDER BY trip_code;

-- 用例 2: 视图 v_route_stats 与 JSONB 看板函数输出核验
SELECT "route_name", "trip_count", "formed_count", "form_rate", "avg_per_person"
  FROM "carpool"."v_route_stats"
 ORDER BY "trip_count" DESC
 LIMIT 5;

SELECT "carpool"."fn_calc_join_preview"('TR2026121701');
SELECT "carpool"."fn_get_dashboard_stats"()->'kpi';

-- 用例 3: 事务内测试 占座扣减 -> FULL -> 取消回滚 -> OPEN
BEGIN;
INSERT INTO "carpool"."cp_booking" ("booking_code","trip_code","passenger_no","seat_count","booking_status")
VALUES ('BK_TEST_01','TR2026121701','2451003',1,'CONFIRMED');
SELECT 'after_book_full' AS step, remain_seats, trip_status FROM "carpool"."cp_trip" WHERE trip_code='TR2026121701';

UPDATE "carpool"."cp_booking" SET booking_status='CANCELLED' WHERE booking_code='BK_TEST_01';
SELECT 'after_cancel_open' AS step, remain_seats, trip_status FROM "carpool"."cp_trip" WHERE trip_code='TR2026121701';
ROLLBACK;

-- 用例 4: 重复占座 UNIQUE 拦截验证 (应触发异常)
DO $$
BEGIN
    INSERT INTO "carpool"."cp_booking" ("booking_code","trip_code","passenger_no","seat_count","booking_status")
    VALUES ('BK_DUP_01','TR2026121701','2451002',1,'CONFIRMED');
    RAISE EXCEPTION 'FAIL: 重复占座未被拦截!';
EXCEPTION WHEN unique_violation THEN
    RAISE NOTICE 'PASS: 重复占座 UNIQUE 约束拦截成功';
END $$;

-- 用例 5: 起终点相同 CHECK 拦截验证 (应触发异常)
DO $$
BEGIN
    INSERT INTO "carpool"."cp_trip" ("trip_code","creator_no","start_loc_code","dest_loc_code","depart_time","total_seats","remain_seats","est_total_fee")
    VALUES ('TR_BAD_LOC','2451001','LOC_GATE_N','LOC_GATE_N',CURRENT_TIMESTAMP + INTERVAL '2 hours',4,3,50);
    RAISE EXCEPTION 'FAIL: 起终点相同未被拦截!';
EXCEPTION WHEN check_violation THEN
    RAISE NOTICE 'PASS: 起终点相同 CHECK 约束拦截成功';
END $$;

-- 用例 6: 低信用分 (<60) 触发器拦截验证 (2451006 信用分55)
DO $$
BEGIN
    INSERT INTO "carpool"."cp_trip" ("trip_code","creator_no","start_loc_code","dest_loc_code","depart_time","total_seats","remain_seats","est_total_fee")
    VALUES ('TR_LOW_CRED','2451006','LOC_GATE_N','LOC_HSR_N',CURRENT_TIMESTAMP + INTERVAL '2 hours',4,3,100);
    RAISE EXCEPTION 'FAIL: 低信用分发车未被拦截!';
EXCEPTION WHEN OTHERS THEN
    RAISE NOTICE 'PASS: 低信用分发车触发器拦截成功 -> %', SQLERRM;
END $$;

DO $$
BEGIN
    INSERT INTO "carpool"."cp_booking" ("booking_code","trip_code","passenger_no","seat_count","booking_status")
    VALUES ('BK_LOW_CRED','TR2026121701','2451006',1,'CONFIRMED');
    RAISE EXCEPTION 'FAIL: 低信用分占座未被拦截!';
EXCEPTION WHEN OTHERS THEN
    RAISE NOTICE 'PASS: 低信用分占座触发器拦截成功 -> %', SQLERRM;
END $$;

-- 用例 7: 违约仲裁成立触发器联动扣分与流水 (事务内验证后回滚)
BEGIN;
UPDATE "carpool"."cp_dispute"
   SET dispute_status = 'APPROVED', admin_note = '核实违约', handled_at = CURRENT_TIMESTAMP
 WHERE dispute_code = 'DP2026121701';
SELECT 'after_dispute' AS step, student_no, credit_score, account_status FROM "base"."cp_student" WHERE student_no='2451005';
SELECT 'new_credit_log' AS step, student_no, delta, dispute_code FROM "carpool"."cp_credit_log" WHERE dispute_code='DP2026121701';
ROLLBACK;

-- 用例 8: 存储过程 sp_close_expired_trips 清理过期车次 (事务内验证后回滚)
BEGIN;
SELECT "carpool"."fn_run_close_expired"() AS close_result;
SELECT 'after_close' AS step, trip_code, trip_status FROM "carpool"."cp_trip" WHERE trip_code='TR2026121502';
ROLLBACK;

-- 用例 9: 手工补录信用流水自动同步信用分 (事务内验证后回滚)
BEGIN;
INSERT INTO "carpool"."cp_credit_log" ("log_code","student_no","delta","reason")
VALUES ('LG_TEST_01','2451001',-15,'测试：手工补录扣分');
SELECT 'after_manual_log' AS step, student_no, credit_score, account_status
  FROM "base"."cp_student" WHERE student_no='2451001';   -- 期望 100 -> 85, NORMAL
ROLLBACK;

-- 用例 10: 申诉重复流转不重复扣分 (事务内验证后回滚)
BEGIN;
UPDATE "carpool"."cp_dispute" SET dispute_status='APPROVED', handled_at=CURRENT_TIMESTAMP WHERE dispute_code='DP2026121701';
UPDATE "carpool"."cp_dispute" SET dispute_status='PENDING' WHERE dispute_code='DP2026121701';
UPDATE "carpool"."cp_dispute" SET dispute_status='APPROVED', handled_at=CURRENT_TIMESTAMP WHERE dispute_code='DP2026121701';
SELECT 'after_reapprove' AS step, credit_score, account_status FROM "base"."cp_student" WHERE student_no='2451005'; -- 期望 75 -> 55，仅扣一次
SELECT 'log_count' AS step, COUNT(*) AS cnt FROM "carpool"."cp_credit_log" WHERE dispute_code='DP2026121701';      -- 期望 1
ROLLBACK;
