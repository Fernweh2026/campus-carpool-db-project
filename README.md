# 校园高频拼车与信用履约系统（数据库大作业）

基于 **KingbaseES V9 + KES Plus v3.1.7-edu + Vue 3 / Element Plus / ECharts 5** 的数据库课程大作业，完整实现 6 张规范化业务表、2 个视图、3 个复合索引、5 个单事件触发器、1 个存储过程、6 个 PL/SQL 业务包、41 个 RESTful 接口（含 5 个自定义 `JSONB` 接口）、RBAC 与行级数据权限（RLS），以及 8 个前端页面（含纯手写 ECharts 实时看板）。

## 目录结构

```text
.
├── carpoolweb/                       # KES Plus 应用源码（不含 node_modules / dist）
├── database/
│   ├── carpoolweb_roles.sql          # 异机还原所需的数据库角色与授权关系（幂等）
│   └── carpoolwebDB_full.sql         # sys_dump 导出的完整整库备份（表/对象/元数据/种子数据）
├── sql/                              # 分步可读 SQL 脚本归档（01~06）
└── docs/                             # 功能简介、技术栈详情、答辩讲稿初稿
```

## 环境要求

- **KingbaseES V9 + KES Plus v3.1.7-edu**（默认端口：数据库 `54901`、服务端 `54801`、网关 `8001`）
- **VS Code** + **`kesplus-vscode-3.1.7-rc.vsix`** 插件
- **Node.js** + **`pnpm`**（本项目使用 `pnpm@8.15.9`）

## 快速配置方式（推荐整库还原）

### 1. 恢复数据库 `carpoolwebDB`

假设 KES Plus 安装在默认路径（以你的实际 `ksql.exe` 路径为准）：

```powershell
# 进入 KingbaseES bin 目录或直接使用完整路径
$KSQL = "<KESPlus安装目录>\kesplus\kes\bin\ksql.exe"
$env:PGCLIENTENCODING = "UTF8"
$env:KINGBASE_PASSWORD = "<你的system数据库密码>"

# 1) 创建空库（Oracle 兼容模式、UTF8）
& $KSQL -h 127.0.0.1 -p 54901 -U system -d test -c 'CREATE DATABASE "carpoolwebDB" WITH ENCODING ''UTF8'';'

# 2) 先创建应用所需的 NOLOGIN 角色与授权
& $KSQL -h 127.0.0.1 -p 54901 -U system -d carpoolwebDB -f .\database\carpoolweb_roles.sql

# 3) 恢复完整数据库
& $KSQL -h 127.0.0.1 -p 54901 -U system -d carpoolwebDB -f .\database\carpoolwebDB_full.sql
```

> 若导入前报目标库已存在，先确认无重要数据后再决定是否覆盖。

### 2. 启动前端项目

1. 将本仓库中的 `carpoolweb/` 复制到你的 KES Plus 工作区（例如 `D:\document\kesplusworkspace\carpoolweb`）。
2. 在 VS Code 中信任该文件夹，点击左侧 **K 图标** → 平台设置连接本地服务端 `http://localhost:54801`。
3. 在 `carpoolweb/` 目录下安装依赖并启动：

```powershell
pnpm install
pnpm run dev
```

4. 浏览器打开 **http://localhost:3000/**（接口自动经 `/api/kes/carpoolweb/...` 代理到 `54801`）。

### 3. 登录与角色演示

- **管理员账号**：`admin`（密码见本地创建应用时的设置；如直接整库还原，使用原应用管理员密码或通过平台管理重置）
- **学生视角（可选）**：登录后进入「系统管理 → 用户管理」，新建账号（如 `2451001` / `2451002`）并分配 **“普通学生”** 角色，即可体验菜单权限隐藏与数据库行级数据隔离（RLS）。

## 备选说明：`sql/` 分步脚本

- `01_schema_and_tables.sql`：建模式、6 张表、约束与索引
- `02_programmable_objects.sql`：视图、标量函数、存储过程、触发器与 JSONB 业务函数
- `03_seed_data.sql`：演示种子数据
- `04_verify_tests.sql`：8 组边界回归测试脚本
- `05_kesplus_packages.sql`：6 个 PL/SQL 业务包与个人档案函数
- `06_kesplus_metadata_and_rbac.sql`：平台元数据、RESTful 接口、菜单、角色与 RLS 注册（注意其中绑定了原实例的 `app_id` / `module_id` / `admin` 用户 ID，若新建空应用需先替换对应 ID）

## 相关文档

- [功能简介](docs/功能简介.md)
- [技术栈详情](docs/技术栈详情.md)
- [答辩 6 分钟讲稿（单人版）](docs/答辩6分钟讲稿_单人版.md)
