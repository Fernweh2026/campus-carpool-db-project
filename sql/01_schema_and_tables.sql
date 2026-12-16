-- ============================================================
-- 《校园高频拼车与信用履约系统》 - 数据库结构定义 (KingbaseES V9)
-- 应用编码: carpoolweb   数据库: carpoolwebDB   模式: base, carpool
-- 严格遵守 KES Plus v3.1.7 规范: 每表保留 id / dept_id / module_code
-- ============================================================

CREATE SCHEMA IF NOT EXISTS "base";
CREATE SCHEMA IF NOT EXISTS "carpool";

-- ------------------------------------------------------------
-- 1. 学生信用档案表 (base.cp_student)
--    student_no 与 KES Plus 内置用户表 kesplus_base.kesplus_user.username 对齐
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS "base"."cp_student" (
    "id"             varchar(32)  NOT NULL DEFAULT lower(sys_guid()),
    "dept_id"        varchar(32)  NOT NULL DEFAULT '0',
    "module_code"    varchar(50)  NOT NULL DEFAULT 'base',
    "student_no"     varchar(20)  NOT NULL,
    "student_name"   varchar(32)  NOT NULL,
    "phone"          varchar(11),
    "college"        varchar(40),
    "credit_score"   integer      NOT NULL DEFAULT 100,
    "account_status" varchar(16)  NOT NULL DEFAULT 'NORMAL',
    "created_at"     timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "pk_cp_student"          PRIMARY KEY ("id"),
    CONSTRAINT "uq_cp_student_no"       UNIQUE ("student_no"),
    CONSTRAINT "chk_cp_student_credit"  CHECK ("credit_score" BETWEEN 0 AND 100),
    CONSTRAINT "chk_cp_student_status"  CHECK ("account_status" IN ('NORMAL', 'RESTRICTED'))
);

COMMENT ON TABLE  "base"."cp_student"                  IS '学生信用档案表';
COMMENT ON COLUMN "base"."cp_student"."student_no"     IS '学号(与登录账号一致)';
COMMENT ON COLUMN "base"."cp_student"."student_name"   IS '学生姓名';
COMMENT ON COLUMN "base"."cp_student"."phone"          IS '联系电话';
COMMENT ON COLUMN "base"."cp_student"."college"        IS '所属学院';
COMMENT ON COLUMN "base"."cp_student"."credit_score"   IS '信用分(0-100)';
COMMENT ON COLUMN "base"."cp_student"."account_status" IS '账户状态(NORMAL/RESTRICTED)';

-- ------------------------------------------------------------
-- 2. 高频集散点字典表 (base.cp_location)
--    专门作为前端 k-picker 动态下拉数据源
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS "base"."cp_location" (
    "id"          varchar(32)  NOT NULL DEFAULT lower(sys_guid()),
    "dept_id"     varchar(32)  NOT NULL DEFAULT '0',
    "module_code" varchar(50)  NOT NULL DEFAULT 'base',
    "loc_code"    varchar(20)  NOT NULL,
    "loc_name"    varchar(50)  NOT NULL,
    "zone_type"   varchar(20)  NOT NULL,
    "is_active"   char(1)      NOT NULL DEFAULT '1',
    "created_at"  timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "pk_cp_location"         PRIMARY KEY ("id"),
    CONSTRAINT "uq_cp_location_code"    UNIQUE ("loc_code"),
    CONSTRAINT "uq_cp_location_name"    UNIQUE ("loc_name"),
    CONSTRAINT "chk_cp_location_zone"   CHECK ("zone_type" IN ('校区', '地铁站', '机场高铁', '商圈')),
    CONSTRAINT "chk_cp_location_active" CHECK ("is_active" IN ('0', '1'))
);

COMMENT ON TABLE  "base"."cp_location"             IS '高频集散点字典表';
COMMENT ON COLUMN "base"."cp_location"."loc_code"  IS '集散点编码';
COMMENT ON COLUMN "base"."cp_location"."loc_name"  IS '集散点名称';
COMMENT ON COLUMN "base"."cp_location"."zone_type" IS '区域类型';
COMMENT ON COLUMN "base"."cp_location"."is_active" IS '是否启用(1启用/0停用)';

-- ------------------------------------------------------------
-- 3. 拼车车次主表 (carpool.cp_trip)
--    约定: remain_seats 为剩余可拼空位，total_seats - remain_seats 为当前已占座人数(含发起人1席)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS "carpool"."cp_trip" (
    "id"             varchar(32)   NOT NULL DEFAULT lower(sys_guid()),
    "dept_id"        varchar(32)   NOT NULL DEFAULT '0',
    "module_code"    varchar(50)   NOT NULL DEFAULT 'carpool',
    "trip_code"      varchar(32)   NOT NULL,
    "creator_no"     varchar(20)   NOT NULL,
    "start_loc_code" varchar(20)   NOT NULL,
    "dest_loc_code"  varchar(20)   NOT NULL,
    "depart_time"    timestamp     NOT NULL,
    "total_seats"    integer       NOT NULL,
    "remain_seats"   integer       NOT NULL,
    "est_total_fee"  numeric(8,2)  NOT NULL,
    "trip_status"    varchar(16)   NOT NULL DEFAULT 'OPEN',
    "remark"         varchar(200),
    "created_at"     timestamp     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "pk_cp_trip"          PRIMARY KEY ("id"),
    CONSTRAINT "uq_cp_trip_code"     UNIQUE ("trip_code"),
    CONSTRAINT "fk_cp_trip_creator"  FOREIGN KEY ("creator_no")     REFERENCES "base"."cp_student" ("student_no"),
    CONSTRAINT "fk_cp_trip_start"    FOREIGN KEY ("start_loc_code") REFERENCES "base"."cp_location" ("loc_code"),
    CONSTRAINT "fk_cp_trip_dest"     FOREIGN KEY ("dest_loc_code")  REFERENCES "base"."cp_location" ("loc_code"),
    CONSTRAINT "chk_cp_trip_seats"   CHECK ("total_seats" BETWEEN 1 AND 6),
    CONSTRAINT "chk_cp_trip_remain"  CHECK ("remain_seats" >= 0 AND "remain_seats" <= "total_seats"),
    CONSTRAINT "chk_cp_trip_fee"     CHECK ("est_total_fee" > 0),
    CONSTRAINT "chk_cp_trip_status"  CHECK ("trip_status" IN ('OPEN', 'FULL', 'COMPLETED', 'EXPIRED', 'CANCELLED')),
    CONSTRAINT "chk_cp_trip_diff_loc" CHECK ("start_loc_code" <> "dest_loc_code")
);

COMMENT ON TABLE  "carpool"."cp_trip"                  IS '拼车车次主表';
COMMENT ON COLUMN "carpool"."cp_trip"."trip_code"      IS '车次编号';
COMMENT ON COLUMN "carpool"."cp_trip"."creator_no"     IS '发起人学号';
COMMENT ON COLUMN "carpool"."cp_trip"."start_loc_code" IS '起点编码';
COMMENT ON COLUMN "carpool"."cp_trip"."dest_loc_code"  IS '终点编码';
COMMENT ON COLUMN "carpool"."cp_trip"."depart_time"    IS '出发时间';
COMMENT ON COLUMN "carpool"."cp_trip"."total_seats"    IS '总座位数(1-6)';
COMMENT ON COLUMN "carpool"."cp_trip"."remain_seats"   IS '剩余空位';
COMMENT ON COLUMN "carpool"."cp_trip"."est_total_fee"  IS '预估总车费(元)';
COMMENT ON COLUMN "carpool"."cp_trip"."trip_status"    IS '车次状态(OPEN/FULL/COMPLETED/EXPIRED/CANCELLED)';
COMMENT ON COLUMN "carpool"."cp_trip"."remark"         IS '行程备注';

-- ------------------------------------------------------------
-- 4. 拼车占座订单表 (carpool.cp_booking)
--    联合唯一约束 uq_cp_booking_trip_user 杜绝同人重复占同一车次
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS "carpool"."cp_booking" (
    "id"             varchar(32)  NOT NULL DEFAULT lower(sys_guid()),
    "dept_id"        varchar(32)  NOT NULL DEFAULT '0',
    "module_code"    varchar(50)  NOT NULL DEFAULT 'carpool',
    "booking_code"   varchar(32)  NOT NULL,
    "trip_code"      varchar(32)  NOT NULL,
    "passenger_no"   varchar(20)  NOT NULL,
    "seat_count"     integer      NOT NULL DEFAULT 1,
    "booking_status" varchar(16)  NOT NULL DEFAULT 'CONFIRMED',
    "joined_at"      timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "pk_cp_booking"            PRIMARY KEY ("id"),
    CONSTRAINT "uq_cp_booking_code"       UNIQUE ("booking_code"),
    CONSTRAINT "uq_cp_booking_trip_user"  UNIQUE ("trip_code", "passenger_no"),
    CONSTRAINT "fk_cp_booking_trip"       FOREIGN KEY ("trip_code")    REFERENCES "carpool"."cp_trip" ("trip_code"),
    CONSTRAINT "fk_cp_booking_passenger"  FOREIGN KEY ("passenger_no") REFERENCES "base"."cp_student" ("student_no"),
    CONSTRAINT "chk_cp_booking_seats"     CHECK ("seat_count" >= 1),
    CONSTRAINT "chk_cp_booking_status"    CHECK ("booking_status" IN ('CONFIRMED', 'CANCELLED'))
);

COMMENT ON TABLE  "carpool"."cp_booking"                  IS '拼车占座订单表';
COMMENT ON COLUMN "carpool"."cp_booking"."booking_code"   IS '订单编号';
COMMENT ON COLUMN "carpool"."cp_booking"."trip_code"      IS '车次编号';
COMMENT ON COLUMN "carpool"."cp_booking"."passenger_no"   IS '乘车人学号';
COMMENT ON COLUMN "carpool"."cp_booking"."seat_count"     IS '占座数量';
COMMENT ON COLUMN "carpool"."cp_booking"."booking_status" IS '订单状态(CONFIRMED/CANCELLED)';

-- ------------------------------------------------------------
-- 5. 违约申诉仲裁表 (carpool.cp_dispute)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS "carpool"."cp_dispute" (
    "id"             varchar(32)   NOT NULL DEFAULT lower(sys_guid()),
    "dept_id"        varchar(32)   NOT NULL DEFAULT '0',
    "module_code"    varchar(50)   NOT NULL DEFAULT 'carpool',
    "dispute_code"   varchar(32)   NOT NULL,
    "trip_code"      varchar(32)   NOT NULL,
    "reporter_no"    varchar(20)   NOT NULL,
    "target_no"      varchar(20)   NOT NULL,
    "reason"         varchar(300)  NOT NULL,
    "dispute_status" varchar(16)   NOT NULL DEFAULT 'PENDING',
    "admin_note"     varchar(200),
    "handled_at"     timestamp,
    "created_at"     timestamp     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "pk_cp_dispute"             PRIMARY KEY ("id"),
    CONSTRAINT "uq_cp_dispute_code"        UNIQUE ("dispute_code"),
    CONSTRAINT "fk_cp_dispute_trip"        FOREIGN KEY ("trip_code")   REFERENCES "carpool"."cp_trip" ("trip_code"),
    CONSTRAINT "fk_cp_dispute_reporter"    FOREIGN KEY ("reporter_no") REFERENCES "base"."cp_student" ("student_no"),
    CONSTRAINT "fk_cp_dispute_target"      FOREIGN KEY ("target_no")   REFERENCES "base"."cp_student" ("student_no"),
    CONSTRAINT "chk_cp_dispute_status"     CHECK ("dispute_status" IN ('PENDING', 'APPROVED', 'REJECTED')),
    CONSTRAINT "chk_cp_dispute_diff_user"  CHECK ("reporter_no" <> "target_no")
);

COMMENT ON TABLE  "carpool"."cp_dispute"                  IS '违约申诉仲裁表';
COMMENT ON COLUMN "carpool"."cp_dispute"."dispute_code"   IS '申诉编号';
COMMENT ON COLUMN "carpool"."cp_dispute"."trip_code"      IS '关联车次编号';
COMMENT ON COLUMN "carpool"."cp_dispute"."reporter_no"    IS '申诉人学号';
COMMENT ON COLUMN "carpool"."cp_dispute"."target_no"      IS '被申诉人学号';
COMMENT ON COLUMN "carpool"."cp_dispute"."reason"         IS '申诉理由';
COMMENT ON COLUMN "carpool"."cp_dispute"."dispute_status" IS '仲裁状态(PENDING/APPROVED/REJECTED)';
COMMENT ON COLUMN "carpool"."cp_dispute"."admin_note"     IS '管理员仲裁说明';

-- ------------------------------------------------------------
-- 6. 信用分变动流水表 (carpool.cp_credit_log)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS "carpool"."cp_credit_log" (
    "id"           varchar(32)   NOT NULL DEFAULT lower(sys_guid()),
    "dept_id"      varchar(32)   NOT NULL DEFAULT '0',
    "module_code"  varchar(50)   NOT NULL DEFAULT 'carpool',
    "log_code"     varchar(32)   NOT NULL,
    "student_no"   varchar(20)   NOT NULL,
    "delta"        integer       NOT NULL,
    "reason"       varchar(200)  NOT NULL,
    "dispute_code" varchar(32),
    "created_at"   timestamp     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "pk_cp_credit_log"         PRIMARY KEY ("id"),
    CONSTRAINT "uq_cp_credit_log_code"    UNIQUE ("log_code"),
    CONSTRAINT "fk_cp_credit_log_student" FOREIGN KEY ("student_no")   REFERENCES "base"."cp_student" ("student_no"),
    CONSTRAINT "fk_cp_credit_log_dispute" FOREIGN KEY ("dispute_code") REFERENCES "carpool"."cp_dispute" ("dispute_code")
);

COMMENT ON TABLE  "carpool"."cp_credit_log"                IS '信用分变动流水表';
COMMENT ON COLUMN "carpool"."cp_credit_log"."log_code"     IS '流水编号';
COMMENT ON COLUMN "carpool"."cp_credit_log"."student_no"   IS '学生学号';
COMMENT ON COLUMN "carpool"."cp_credit_log"."delta"        IS '分值变动(正加负扣)';
COMMENT ON COLUMN "carpool"."cp_credit_log"."reason"       IS '变动原因';
COMMENT ON COLUMN "carpool"."cp_credit_log"."dispute_code" IS '关联申诉编号';

-- ------------------------------------------------------------
-- 7. 业务索引设计 (3 个核心复合索引)
-- ------------------------------------------------------------
CREATE INDEX IF NOT EXISTS "idx_cp_trip_search"
    ON "carpool"."cp_trip" ("dest_loc_code", "depart_time", "trip_status");

CREATE INDEX IF NOT EXISTS "idx_cp_booking_passenger"
    ON "carpool"."cp_booking" ("passenger_no", "booking_status");

CREATE INDEX IF NOT EXISTS "idx_cp_credit_log_student"
    ON "carpool"."cp_credit_log" ("student_no", "created_at");
