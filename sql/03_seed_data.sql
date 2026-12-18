-- ============================================================
-- 《校园高频拼车与信用履约系统》 - 初始演示种子数据
-- 说明: 插入订单后触发器自动扣减 cp_trip.remain_seats 并联动状态
-- ============================================================

-- 1. 学生信用档案 (6名学生，前3名对应后续可登录测试账号)
--    说明: 初始分值统一为 100，末尾插入的历史信用流水会由 trg_credit_log_sync 触发器
--          自动回算为 2451003=80 / 2451005=75 / 2451006=55(RESTRICTED)
INSERT INTO "base"."cp_student" ("id","dept_id","module_code","student_no","student_name","phone","college","credit_score","account_status") VALUES
('10000000000000000000000000000001','0','base','2451001','林知夏','13800010001','计算机与信息学院',100,'NORMAL'),
('10000000000000000000000000000002','0','base','2451002','陈屿','13800010002','电子与电气学院',95,'NORMAL'),
('10000000000000000000000000000003','0','base','2451003','苏晚晴','13800010003','机械工程学院',100,'NORMAL'),
('10000000000000000000000000000004','0','base','2451004','周明远','13800010004','经济管理学院',100,'NORMAL'),
('10000000000000000000000000000005','0','base','2451005','许嘉言','13800010005','数学与统计学院',100,'NORMAL'),
('10000000000000000000000000000006','0','base','2451006','陆景行','13800010006','人工智能学院',100,'NORMAL');

-- 2. 高频集散点字典 (8个节点，覆盖4类区域类型)
INSERT INTO "base"."cp_location" ("id","dept_id","module_code","loc_code","loc_name","zone_type","is_active") VALUES
('20000000000000000000000000000001','0','base','LOC_GATE_N','北门网约车停靠点','校区','1'),
('20000000000000000000000000000002','0','base','LOC_GATE_S','南门广场上车区','校区','1'),
('20000000000000000000000000000003','0','base','LOC_DORM_E','东区宿舍驿站','校区','1'),
('20000000000000000000000000000004','0','base','LOC_METRO_2','地铁2号线学府路站','地铁站','1'),
('20000000000000000000000000000005','0','base','LOC_HSR_N','虹桥高铁枢纽北广场','机场高铁','1'),
('20000000000000000000000000000006','0','base','LOC_AIR_T2','浦东机场T2出发层','机场高铁','1'),
('20000000000000000000000000000007','0','base','LOC_MALL_W','万象汇商圈南口','商圈','1'),
('20000000000000000000000000000008','0','base','LOC_TECH_P','张江科创园西门','商圈','1');

-- 3. 拼车车次 (12条: 未来OPEN / FULL + 历史COMPLETED + 1条过期待清理OPEN)
--    注意: remain_seats 初始设 total_seats - 1(发起人占1席)，后续插入订单由触发器扣减
INSERT INTO "carpool"."cp_trip" ("id","dept_id","module_code","trip_code","creator_no","start_loc_code","dest_loc_code","depart_time","total_seats","remain_seats","est_total_fee","trip_status","remark") VALUES
('30000000000000000000000000000001','0','carpool','TR2026121701','2451001','LOC_GATE_N','LOC_HSR_N', CURRENT_TIMESTAMP + INTERVAL '2 hours',  4, 3, 120.00, 'OPEN', '赶高铁G102，可拼一大行李箱'),
('30000000000000000000000000000002','0','carpool','TR2026121702','2451002','LOC_GATE_S','LOC_AIR_T2',CURRENT_TIMESTAMP + INTERVAL '4 hours',  4, 3, 210.00, 'OPEN', '国际航班提前出发，欢迎同拼'),
('30000000000000000000000000000003','0','carpool','TR2026121703','2451004','LOC_DORM_E','LOC_HSR_N', CURRENT_TIMESTAMP + INTERVAL '5 hours',  3, 2, 118.00, 'OPEN', '后备箱空间充足，只拼2人更宽敞'),
('30000000000000000000000000000004','0','carpool','TR2026121704','2451003','LOC_GATE_N','LOC_MALL_W',CURRENT_TIMESTAMP + INTERVAL '6 hours',  4, 3,  48.00, 'OPEN', '周末晚饭聚餐拼车直达'),
('30000000000000000000000000000005','0','carpool','TR2026121705','2451005','LOC_GATE_S','LOC_METRO_2',CURRENT_TIMESTAMP + INTERVAL '1 hour', 3, 2,  26.00, 'OPEN', '下雨急拼地铁站，马上发车'),
('30000000000000000000000000000006','0','carpool','TR2026121706','2451001','LOC_GATE_N','LOC_TECH_P',CURRENT_TIMESTAMP + INTERVAL '1 day',   4, 3,  86.00, 'OPEN', '明天早上实习通勤拼车'),
('30000000000000000000000000000007','0','carpool','TR2026121707','2451002','LOC_GATE_N','LOC_HSR_N', CURRENT_TIMESTAMP + INTERVAL '3 hours',  3, 2, 116.00, 'OPEN', '下午高铁站拼车，准点出发'),
('30000000000000000000000000000008','0','carpool','TR2026121601','2451004','LOC_GATE_N','LOC_HSR_N', CURRENT_TIMESTAMP - INTERVAL '2 days',   4, 0, 124.00, 'COMPLETED', '已顺利成团到达'),
('30000000000000000000000000000009','0','carpool','TR2026121602','2451001','LOC_GATE_S','LOC_AIR_T2',CURRENT_TIMESTAMP - INTERVAL '1 day',    4, 1, 204.00, 'COMPLETED', '准点抵达航站楼'),
('30000000000000000000000000000010','0','carpool','TR2026121603','2451003','LOC_GATE_N','LOC_MALL_W',CURRENT_TIMESTAMP - INTERVAL '3 days',   4, 0,  46.00, 'COMPLETED', '商圈往返已结束'),
('30000000000000000000000000000011','0','carpool','TR2026121501','2451005','LOC_DORM_E','LOC_METRO_2',CURRENT_TIMESTAMP - INTERVAL '4 days',  4, 2,  24.00, 'EXPIRED',   '发车时间已过自动归档'),
('30000000000000000000000000000012','0','carpool','TR2026121502','2451002','LOC_GATE_N','LOC_HSR_N', CURRENT_TIMESTAMP - INTERVAL '3 hours',  4, 3, 122.00, 'OPEN',      '待清理的过期测试车次');

-- 4. 拼车占座订单 (插入 CONFIRMED 订单时触发器会自动扣减余座，TR2026121707 将满员变 FULL!)
INSERT INTO "carpool"."cp_booking" ("id","dept_id","module_code","booking_code","trip_code","passenger_no","seat_count","booking_status") VALUES
('40000000000000000000000000000001','0','carpool','BK2026121701','TR2026121701','2451002',1,'CONFIRMED'),
('40000000000000000000000000000002','0','carpool','BK2026121702','TR2026121701','2451004',1,'CONFIRMED'),
('40000000000000000000000000000003','0','carpool','BK2026121703','TR2026121702','2451001',1,'CONFIRMED'),
('40000000000000000000000000000004','0','carpool','BK2026121704','TR2026121703','2451003',1,'CONFIRMED'),
('40000000000000000000000000000005','0','carpool','BK2026121705','TR2026121704','2451001',1,'CONFIRMED'),
('40000000000000000000000000000006','0','carpool','BK2026121706','TR2026121707','2451003',1,'CONFIRMED'),
('40000000000000000000000000000007','0','carpool','BK2026121707','TR2026121707','2451004',1,'CONFIRMED'),
('40000000000000000000000000000008','0','carpool','BK2026121708','TR2026121706','2451005',1,'CANCELLED');

-- 5. 违约申诉仲裁记录 (含 1 条 PENDING 供管理员页面现场仲裁演示)
INSERT INTO "carpool"."cp_dispute" ("id","dept_id","module_code","dispute_code","trip_code","reporter_no","target_no","reason","dispute_status","admin_note","handled_at") VALUES
('50000000000000000000000000000001','0','carpool','DP2026121701','TR2026121701','2451001','2451005','临出发前10分钟未到停靠点且未提前取消','PENDING',NULL,NULL),
('50000000000000000000000000000002','0','carpool','DP2026121601','TR2026121601','2451004','2451003','未按约定时间到达北门导致晚点发车','APPROVED','核实聊天记录属实，扣20分',CURRENT_TIMESTAMP - INTERVAL '1 day'),
('50000000000000000000000000000003','0','carpool','DP2026121602','TR2026121602','2451001','2451002','双方因等待时间产生误解','REJECTED','实际仅迟到3分钟，驳回申诉',CURRENT_TIMESTAMP - INTERVAL '12 hours');

-- 6. 历史信用分变动流水
--    说明: 以下 3 条流水插入时，trg_credit_log_sync 会自动更新 cp_student.credit_score 与 account_status
--          2451003: 100-20=80(NORMAL) | 2451005: 100-25=75(NORMAL) | 2451006: 100-45=55(RESTRICTED)
INSERT INTO "carpool"."cp_credit_log" ("id","dept_id","module_code","log_code","student_no","delta","reason","dispute_code") VALUES
('60000000000000000000000000000001','0','carpool','LG2026121601','2451003',-20,'违约仲裁成立：未按约定时间到达北门导致晚点发车','DP2026121601'),
('60000000000000000000000000000002','0','carpool','LG2026121501','2451006',-45,'多次爽约累计扣分，低于60分已限制发单占座',NULL),
('60000000000000000000000000000003','0','carpool','LG2026121401','2451005',-25,'历史未及时告知取消行程扣分',NULL);
