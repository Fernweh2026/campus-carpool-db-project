-- ============================================================
-- 《校园高频拼车与信用履约系统》 - 答辩/截图前演示数据维护脚本
-- 用途: 整库 dump 中的车次时间戳是导出时刻的固定值，时间久了会全部"过期"。
--       在答辩或截图前执行本脚本，把 12 条演示车次恢复成种子脚本设计的相对时间。
-- 用法: ksql -d carpoolwebDB -f sql/00_reset_demo.sql
-- ============================================================

UPDATE "carpool"."cp_trip"
   SET "depart_time" = CURRENT_TIMESTAMP + CASE "trip_code"
       WHEN 'TR2026121701' THEN INTERVAL '2 hours'
       WHEN 'TR2026121702' THEN INTERVAL '4 hours'
       WHEN 'TR2026121703' THEN INTERVAL '5 hours'
       WHEN 'TR2026121704' THEN INTERVAL '6 hours'
       WHEN 'TR2026121705' THEN INTERVAL '1 hour'
       WHEN 'TR2026121706' THEN INTERVAL '1 day'
       WHEN 'TR2026121707' THEN INTERVAL '3 hours'
       WHEN 'TR2026121601' THEN INTERVAL '-2 days'
       WHEN 'TR2026121602' THEN INTERVAL '-1 day'
       WHEN 'TR2026121603' THEN INTERVAL '-3 days'
       WHEN 'TR2026121501' THEN INTERVAL '-4 days'
       WHEN 'TR2026121502' THEN INTERVAL '-3 hours'
   END
 WHERE "trip_code" IN ('TR2026121701','TR2026121702','TR2026121703','TR2026121704',
                       'TR2026121705','TR2026121706','TR2026121707','TR2026121601',
                       'TR2026121602','TR2026121603','TR2026121501','TR2026121502');

-- 若演示过程中已把车次占用/仲裁/清理成不可逆状态，可改为"清空业务表后重跑种子脚本"：
-- TRUNCATE TABLE "carpool"."cp_credit_log", "carpool"."cp_dispute", "carpool"."cp_booking",
--                "carpool"."cp_trip", "base"."cp_location", "base"."cp_student" CASCADE;
-- \i sql/03_seed_data.sql