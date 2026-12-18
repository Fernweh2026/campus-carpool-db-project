# 校园高频拼车与信用履约系统（数据库大作业）

基于 **KingbaseES V9 + KES Plus v3.1.7-edu + Vue 3 / Element Plus / ECharts 5** 的数据库课程大作业，完整实现 6 张规范化业务表、2 个视图、3 个复合索引、**6 个单事件触发器**、1 个存储过程、6 个 PL/SQL 业务包、41 个 RESTful 接口（含 5 个自定义 `JSONB` 接口）、RBAC 与行级数据权限（RLS），以及 8 个前端页面（含纯手写 ECharts 实时看板）。

## 目录结构

```text
.
├── carpoolweb/                       # KES Plus 应用源码（不含 node_modules / dist）
├── database/
│   ├── carpoolweb_roles.sql          # 异机还原所需的数据库角色与授权关系（幂等）
│   └── carpoolwebDB_full.sql         # sys_dump 导出的完整整库备份（表/对象/元数据/种子数据/平台账号与缓存）
├── sql/                              # 分步可读 SQL 脚本归档（00~07）
│   ├── 00_reset_demo.sql             # 按相对当前时间刷新 12 个演示车次出发时间
│   ├── 01_schema_and_tables.sql      # 模式、6 张表、约束、3 个复合索引
│   ├── 02_programmable_objects.sql   # 2 个视图、6 个触发器、存储过程、函数
│   ├── 03_seed_data.sql              # 演示种子数据（流水经触发器回算信用分）
│   ├── 04_verify_tests.sql           # 10 组边界回归测试（事务内 ROLLBACK）
│   ├── 05_kesplus_packages.sql       # 6 个 PL/SQL 业务包与个人档案函数
│   ├── 06_kesplus_metadata_and_rbac.sql # 平台元数据、41 接口、菜单、角色、RLS 注册
│   └── 07_platform_accounts.sql      # 6 个学生账号、个人数据库角色与 USER 登录缓存（幂等）
├── docs/                             # 功能简介、技术栈详情、答辩讲稿、系统设计报告与运行截图
└── README.md
```

## 环境要求

- **KingbaseES V9 + KES Plus v3.1.7-edu**（本机安装示例：`D:\kingbase\kesplus`；默认端口：数据库 `54901`、服务端 `54801`、网关 `8001`）
- **VS Code** + **`kesplus-vscode-3.1.7-rc.vsix`** 插件
- **Node.js** + **`pnpm`**（本项目使用 `pnpm@8.15.9`）

## 快速配置方式（推荐整库还原）

### 1. 恢复数据库 `carpoolwebDB`

假设 `ksql.exe` 位于 `<KESPlus安装目录>\kes\bin\ksql.exe`：

```powershell
$KSQL = "D:\kingbase\kesplus\kes\bin\ksql.exe"
$env:PGCLIENTENCODING = "UTF8"
$env:KINGBASE_PASSWORD = "<你的 system 数据库密码>"

# 1) 创建空库（UTF8；若已存在请先确认是否覆盖）
& $KSQL -w -h 127.0.0.1 -p 54901 -U system -d test -c 'CREATE DATABASE "carpoolwebDB" WITH ENCODING ''UTF8'';'

# 2) 先创建应用所需的 NOLOGIN 角色与授权（幂等）
& $KSQL -w -h 127.0.0.1 -p 54901 -U system -d carpoolwebDB -f .\database\carpoolweb_roles.sql

# 3) 恢复完整数据库（含表/对象/元数据/种子数据/平台账号）
& $KSQL -w -h 127.0.0.1 -p 54901 -U system -d carpoolwebDB -f .\database\carpoolwebDB_full.sql

# 4) 初始化 6 个学生演示账号、个人数据库角色与 USER 缓存（幂等）
& $KSQL -w -h 127.0.0.1 -p 54901 -U system -d carpoolwebDB -f .\sql\07_platform_accounts.sql

# 5) 刷新演示车次出发时间（可选，演示/答辩前执行）
& $KSQL -w -h 127.0.0.1 -p 54901 -U system -d carpoolwebDB -f .\sql\00_reset_demo.sql
```

> 说明：
> - `database/carpoolwebDB_full.sql` 使用 `sys_dump` 导出，**不包含**数据库角色与登录用户；因此步骤 2 的 `carpoolweb_roles.sql` 必须先行执行。
> - 平台表正常依赖 `kesplus_manage.kes_application` 中的应用注册记录与 `install.conf`（其中 `KESPLUS_DATABASE_DB=kesplus_platform`）。若曾误删平台系统包（`http` / `utils` 等）导致恢复报 `search_path` 相关错误，可执行仓库内 `fix_packages.sql` 修复。
> - 若手工只跑了 `sql/01~06` 而未经整库还原，请确保 `kingbase` 库连接用户为 `system`（具备 `kesplus_platform` / `kesplus_base` 权限），并已通过 KES Plus 创建应用 `carpoolweb` 及 `admin` 管理员账号，再执行 `sql/07_platform_accounts.sql`（依赖 `kesplus_platform.sys_auth` 包和角色 `student` / `student` 权限映射）。

### 2. 启动前端项目

1. 将仓库中的 `carpoolweb/` 复制或链接到 KES Plus 工作区（例如 `D:\kingbase\kesplus\workspace\carpoolweb`，或直接在本仓库 `carpoolweb/` 下开发）。
2. 在 VS Code 中信任该文件夹，点击左侧 **K 图标** → 平台设置连接本地服务端 `http://localhost:54801`。
3. 在 `carpoolweb/` 目录下安装依赖并启动：

```powershell
pnpm install
pnpm run dev
```

4. 浏览器打开 **http://localhost:3000/**（接口自动经 `/api/kes/carpoolweb/...` 代理到 `54801`）。
5. 若后端服务未启动，可直接运行一键启动脚本（本机路径）：`D:\kingbase\kesplus\...` 对应服务或仓库上级目录的 `start-kes.ps1`。

### 3. 登录与角色演示

| 角色 | 账号 | 密码 | 说明 |
| --- | --- | --- | --- |
| 管理员（`appAdmin` / `developmentRole`） | `admin` | `admin123456` | 全部 8 个页面、违约仲裁、一键清理过期车次、学生/集散点维护、全部 41 个业务接口 |
| 普通学生（`student`） | `2451001` ~ `2451006` | `123456` | 仅见工作台与拼车业务 5 个子菜单；数据库 RLS 仅返回本人数据 |

学生演示数据（与 `sql/03_seed_data.sql` 一致）：

| 学号 | 姓名 | 信用分 | 账户状态 | 演示要点 |
| --- | --- | --- | --- | --- |
| 2451001 | 林知夏 | 100 | NORMAL | 主演示账号：2 条占座订单、2 条相关申诉、0 条信用流水 |
| 2451002 | 陈屿 | 95 | NORMAL | 发起人视角 |
| 2451003 | 苏晚晴 | 80 | NORMAL | 历史流水 -20（关联 DP2026121601） |
| 2451004 | 周明远 | 100 | NORMAL | 普通学生 |
| 2451005 | 许嘉言 | 75 | NORMAL | 待处理申诉 DP2026121701 的被投诉人（判定违约后 75→55 受限） |
| 2451006 | 陆景行 | 55 | RESTRICTED | 低信用受限，触发 `BEFORE INSERT` 触发器拦截发车/占座 |

> 学生账号由 `sql/07_platform_accounts.sql` 幂等创建：除 `kesplus_base` 平台用户/角色/部门记录外，还为每个学生创建 KES Plus 个人数据库角色 `u:carpoolweb:<学号>:c4ca4238` 并授予 `r:carpoolweb:student`、`r:kes_plus:carpoolweb:base`，同时重建 `kesplus_platform.kesplus_sys_cache` 中的 `USER` 缓存行（`cache_key=<uid>_1`，含 `dept/user/config/roleIds/restfulIds`）。缺少个人角色或缓存行会导致登录返回 `TOKEN_EXPIRED (kesplus_token_601)`。

## 备选说明：`sql/` 分步脚本

- `00_reset_demo.sql`：按 `trip_code` 刷新 12 个演示车次 `depart_time` 为相对当前时间的动态时间
- `01_schema_and_tables.sql`：建模式、6 张表、约束与索引
- `02_programmable_objects.sql`：视图、标量函数、存储过程、6 个触发器与 JSONB 业务函数
- `03_seed_data.sql`：演示种子数据（6 学生 / 8 集散点 / 12 车次 / 8 订单 / 3 申诉 / 3 信用流水）
- `04_verify_tests.sql`：10 组边界回归测试脚本（均 `ROLLBACK`）
- `05_kesplus_packages.sql`：6 个 PL/SQL 业务包与个人档案函数
- `06_kesplus_metadata_and_rbac.sql`：平台元数据、RESTful 接口、菜单、角色与 RLS 注册（注意其中绑定了原实例的 `app_id` / `module_id` / `admin` 用户 ID，若新建空应用需先替换对应 ID）
- `07_platform_accounts.sql`：6 个学生账号、个人数据库角色与 USER 登录缓存初始化（幂等）

## 数据库对象速览

| 类别 | 数量 | 对象 |
| --- | --- | --- |
| 业务表 | 6 | `base.cp_student`、`base.cp_location`、`carpool.cp_trip`、`carpool.cp_booking`、`carpool.cp_dispute`、`carpool.cp_credit_log` |
| 复合索引 | 3 | `idx_cp_trip_search`、`idx_cp_booking_passenger`、`idx_cp_credit_log_student` |
| 视图 | 2 | `carpool.v_trip_hall`、`carpool.v_route_stats` |
| 触发器 | 6 | `trg_credit_guard_trip`、`trg_credit_guard_booking`、`trg_booking_after_insert`、`trg_booking_after_update`、`trg_dispute_after_update`、`trg_credit_log_sync` |
| 存储过程 | 1 | `carpool.sp_close_expired_trips` |
| 业务函数 | 6 | `fn_calc_avg_price_num`、`fn_calc_join_preview`、`fn_quick_join_trip`、`fn_get_dashboard_stats`、`fn_run_close_expired`、`fn_get_student_profile` |
| PL/SQL 包 | 6 | `pkg_cp_student`、`pkg_cp_location`、`pkg_cp_trip`、`pkg_cp_booking`、`pkg_cp_dispute`、`pkg_cp_credit_log` |
| RESTful 接口 | 41 | 36 个标准 CRUD + 5 个自定义 JSONB 接口（`dashboardStats` / `calcJoinPreview` / `quickJoinTrip` / `runCloseExpired` / `myProfile`） |
| 前端页面 | 8 | 工作台、实时拼车看板、拼车大厅、占座订单、违约申诉仲裁、信用变动流水、学生信用档案、高频集散点维护 |

## 回归测试

```powershell
$env:KINGBASE_PASSWORD = "<system密码>"
& "D:\kingbase\kesplus\kes\bin\ksql.exe" -w -h 127.0.0.1 -p 54901 -U system -d carpoolwebDB -f .\sql\04_verify_tests.sql
```

`04_verify_tests.sql` 共 10 组用例，全部在事务中执行并 `ROLLBACK`，逐项输出期望结果集（用例 4、5、6 额外输出 `PASS` 通知），结果与系统设计报告表 5-1 的断言逐项一致：

1. 视图/种子数据行数与基础约束核验；2. `v_route_stats` + `fn_calc_join_preview` + `fn_get_dashboard_stats` 聚合核验；3. 占座扣座→`FULL`→取消回滚→`OPEN` 事务闭环；4. 重复占座触发 `UNIQUE (trip_code, passenger_no)`；5. 起终点相同触发 `CHECK`；6. 低信用学生 `2451006` 发车/占座拦截；7. 仲裁 `APPROVED` 扣分并写流水后回滚；8. `fn_run_close_expired()` 过期批量归档；9. 手工信用流水 `-15` 经 `trg_credit_log_sync` 同步学生信用分 100→85；10. 申诉 `APPROVED→PENDING→APPROVED` 重复流转只扣一次（2451005 75→55，流水仅 1 条）。

## 相关文档

- [功能简介](docs/功能简介.md)
- [技术栈详情](docs/技术栈详情.md)
- [答辩 6 分钟讲稿（单人版）](docs/答辩6分钟讲稿_单人版.md)
- [系统设计报告（Word / PDF）](docs/系统设计报告.docx) 及配套运行截图 `docs/screenshots/`