-- ============================================================================
-- 07_platform_accounts.sql
-- 校园拼车系统 KES Plus 平台侧演示账号与权限初始化脚本（幂等，可重复执行）
--
-- 作用：
--   1. 在 kesplus_base 中创建 6 个学生账号（2451001 ~ 2451006，密码均为 123456）：
--      kesplus_user / kesplus_user_info / kesplus_user_dept / kesplus_user_role；
--   2. 为每个学生创建 KES Plus 个人数据库角色 u:<app>:<username>:<md5(deptId)[1..8]>
--      （sys_auth.create_app_user_role），并授予业务角色 r:carpoolweb:student 与
--      基础角色 r:kes_plus:carpoolweb:base（与 admin 的角色继承关系保持一致）；
--   3. 重建 kesplus_platform.kesplus_sys_cache 中 cache_type='USER' 的登录缓存行
--      （cache_key = <uid>_1，包含 dept / user / config / roleIds / restfulIds），
--      避免首次登录时因缓存缺失或角色不完整返回 TOKEN_EXPIRED(kesplus_token_601)。
--
-- 前置条件（须已存在）：
--   * 应用 carpoolweb 已注册，业务角色 code='student'（r:carpoolweb:student）、
--     code='appBase'（classify=1）及其角色-权限-接口映射已配置；
--   * 数据库角色 r:carpoolweb:student、r:kes_plus:carpoolweb:base 已存在；
--   * 以 system（或具备 kesplus_platform / kesplus_base 读写与角色管理权限的账号）
--     连接 carpoolwebDB 执行：ksql -U system -d carpoolwebDB -f sql/07_platform_accounts.sql
--
-- 说明：本脚本中的平台表结构基于 KES Plus V3.1.7；若版本不同，请先用
--       \d kesplus_base.kesplus_user 等命令核对字段。
-- ============================================================================

DO $$
DECLARE
    r_num     integer;
    v_no      text;
    v_name    text;
    v_phone   text;
    v_uid     text;
    v_role_id text;
    v_std_role text := 'r:carpoolweb:student';
    v_base_role text := 'r:kes_plus:carpoolweb:base';
    v_db_role text;
    v_role_ids text;
    v_restful_ids text;
    v_config  jsonb;
    v_dept    jsonb;
    v_user    jsonb;
    v_cache   jsonb;
    v_pwd     text := md5(md5('123456')); -- 123456 的两层 MD5，与 KES Plus 前端加盐规则一致
BEGIN
    -- 1. 平台全局配置（jwt 密钥、有效期、注入检测等）聚合为 jsonb
    SELECT jsonb_object_agg(config_key, config_value)
      INTO v_config
      FROM kesplus_platform.kesplus_sys_config
     WHERE is_deleted = 0;

    -- 2. 根部门缓存结构（dept_id = '1'）
    SELECT jsonb_build_object(
               'id', d.id, 'pid', d.pid, 'enabled', d.enabled, 'classify', d.classify,
               'deptCode', d.dept_code, 'deptName', d.dept_name, 'deptType', d.dept_type,
               'tenantId', d.tenant_id, 'treePath', d.tree_path, 'companyId', d.company_id,
               'managerUserId', d.manager_user_id,
               'depts', jsonb_build_array(
                   jsonb_build_object(
                       'id', d.id, 'pid', d.pid, 'enabled', d.enabled, 'classify', d.classify,
                       'deptCode', d.dept_code, 'deptName', d.dept_name, 'deptType', d.dept_type,
                       'tenantId', d.tenant_id, 'treePath', d.tree_path, 'companyId', d.company_id,
                       'managerUserId', d.manager_user_id)),
               'deptNames', d.dept_name)
      INTO v_dept
      FROM kesplus_base.kesplus_dept d
     WHERE d.id = '1';

    IF v_dept IS NULL THEN
        RAISE EXCEPTION '未找到根部门 dept_id=1，请先在 KES Plus 中初始化组织架构';
    END IF;
    IF v_config IS NULL THEN
        RAISE EXCEPTION '未读取到 kesplus_platform.kesplus_sys_config 配置，请检查平台是否已初始化';
    END IF;

    -- 普通学生业务角色
    SELECT id INTO v_role_id
      FROM kesplus_base.kesplus_base_role
     WHERE code = 'student'
     LIMIT 1;
    IF v_role_id IS NULL THEN
        RAISE EXCEPTION '未找到业务角色 code=student，请先在 KES Plus 角色管理中创建普通学生角色';
    END IF;

    -- 3. 逐个学生创建平台账号 / 部门 / 角色 / 个人数据库角色 / USER 缓存
    FOR r_num, v_no, v_name, v_phone IN
        SELECT * FROM (VALUES
            (1, '2451001', '林知夏', '13800010001'),
            (2, '2451002', '陈屿',   '13800010002'),
            (3, '2451003', '苏晚晴', '13800010003'),
            (4, '2451004', '周明远', '13800010004'),
            (5, '2451005', '许嘉言', '13800010005'),
            (6, '2451006', '陆景行', '13800010006')
        ) AS t(n, no, nm, ph)
    LOOP
        SELECT id INTO v_uid FROM kesplus_base.kesplus_user WHERE username = v_no LIMIT 1;
        IF v_uid IS NULL THEN
            v_uid := md5('carpool_user_' || v_no);
            INSERT INTO kesplus_base.kesplus_user
                (id, username, password, real_name, phone, user_code, user_type, enabled,
                 is_admin, is_vip, dept_id, user_source, login_lock, create_time, create_by)
            VALUES
                (v_uid, v_no, v_pwd, v_name, v_phone, v_no, 0, 1,
                 false, false, '0', 0, 0, current_timestamp, v_uid);
        ELSE
            UPDATE kesplus_base.kesplus_user
               SET real_name = v_name, phone = v_phone, user_code = v_no,
                   enabled = 1, is_admin = false
             WHERE id = v_uid;
        END IF;

        -- 用户扩展信息
        IF NOT EXISTS (SELECT 1 FROM kesplus_base.kesplus_user_info WHERE id = v_uid) THEN
            INSERT INTO kesplus_base.kesplus_user_info (id, create_time, create_by, dept_id)
            VALUES (v_uid, current_timestamp, v_uid, '0');
        END IF;

        -- 用户-部门（默认根组织 dept_id='1'）
        IF NOT EXISTS (SELECT 1 FROM kesplus_base.kesplus_user_dept WHERE user_id = v_uid AND current_dept_id = '1') THEN
            INSERT INTO kesplus_base.kesplus_user_dept
                (id, user_id, current_dept_id, default_flag, login_flag, enabled, create_time, create_by, dept_id)
            VALUES
                (md5('carpool_udept_' || v_uid || '_1'), v_uid, '1', true, false, 1, current_timestamp, v_uid, '0');
        END IF;

        -- 用户-角色（普通学生）
        IF NOT EXISTS (SELECT 1 FROM kesplus_base.kesplus_user_role WHERE user_id = v_uid AND role_id = v_role_id) THEN
            INSERT INTO kesplus_base.kesplus_user_role
                (id, user_id, role_id, role_name, current_dept_id, role_code, create_time, create_by, dept_id, relate_type)
            VALUES
                (md5('carpool_urole_' || v_uid || '_' || v_role_id), v_uid, v_role_id,
                 '普通学生', '1', 'student', current_timestamp, v_uid, '0', 1);
        END IF;

        -- 个人数据库角色：u:carpoolweb:<username>:<substr(md5(deptId),1,8)>
        SELECT kesplus_platform.sys_auth.get_user_role_name('1', v_no, '1') INTO v_db_role;
        IF v_db_role IS NULL THEN
            RAISE EXCEPTION '无法计算用户 % 的个人数据库角色名，请确认 kesplus_platform.sys_auth 包可用', v_no;
        END IF;
        IF NOT EXISTS (SELECT 1 FROM sys_roles WHERE rolname = v_db_role) THEN
            CALL kesplus_platform.sys_auth.create_app_user_role(v_no, '1');
        END IF;
        EXECUTE format('GRANT "%s" TO %I', v_std_role, v_db_role);
        EXECUTE format('GRANT "%s" TO %I', v_base_role, v_db_role);

        -- 重建 USER 登录缓存（kesplus_sys_cache）
        SELECT string_agg(DISTINCT rid, ',' ORDER BY rid)
          INTO v_role_ids
          FROM (
              SELECT role_id AS rid FROM kesplus_base.kesplus_user_role WHERE user_id = v_uid
              UNION
              SELECT id FROM kesplus_base.kesplus_base_role WHERE classify = 1
          ) rs;

        -- 与平台角色-权限-接口视图一致：kesplus_base.kesplus_v_role_restful
        -- 按角色权限记录顺序拼接全部 restful_id（保留重复项，与原缓存生成逻辑一致）
        SELECT string_agg(restful_id, ',')
          INTO v_restful_ids
          FROM kesplus_base.kesplus_v_role_restful
         WHERE role_id IN (
              SELECT role_id FROM kesplus_base.kesplus_user_role WHERE user_id = v_uid
              UNION
              SELECT id FROM kesplus_base.kesplus_base_role WHERE classify = 1
         );

        v_user := jsonb_build_object(
            'id', v_uid, 'userId', v_uid, 'username', v_no, 'userCode', v_no,
            'realName', v_name, 'nickName', NULL, 'password', v_pwd,
            'phone', v_phone, 'email', NULL, 'gender', NULL, 'nation', NULL,
            'address', NULL, 'birthday', NULL, 'avatarPath', NULL, 'nativePlace', NULL,
            'entryDate', NULL, 'education', NULL, 'urgentPhone', NULL, 'pwdResetTime', NULL,
            'certificateType', NULL, 'certificateNumber', NULL, 'isVip', false,
            'isAdmin', false, 'enabled', 1, 'userType', 0, 'userSort', NULL,
            'deptId', '1', 'deptName', '默认根组织', 'companyId', '1',
            'comeFrom', '1', 'roleVersion', '-1');

        v_cache := jsonb_build_object(
            'dept', v_dept,
            'user', v_user,
            'config', v_config,
            'roleIds', COALESCE(v_role_ids, ''),
            'restfulIds', COALESCE(v_restful_ids, '')
        );

        DELETE FROM kesplus_platform.kesplus_sys_cache
         WHERE cache_type = 'USER'
           AND (cache_key = v_uid || '_1' OR cache_key LIKE v_uid || '%');

        INSERT INTO kesplus_platform.kesplus_sys_cache (id, cache_type, cache_key, cache_value, create_time)
        VALUES (md5('carpool_cache_' || v_uid || '_1'), 'USER', v_uid || '_1', v_cache, current_timestamp);

        RAISE NOTICE '学生 % (%) 就绪：uid=%，个人数据库角色=%', v_no, v_name, v_uid, v_db_role;
    END LOOP;
END $$;

-- 验证查询：列出 6 个学生账号及其 USER 缓存
SELECT u.user_code, u.real_name, u.enabled, u.is_admin,
       (SELECT count(*) FROM kesplus_base.kesplus_user_role r WHERE r.user_id = u.id) AS role_cnt,
       length(c.cache_value::text) AS cache_len
  FROM kesplus_base.kesplus_user u
  LEFT JOIN kesplus_platform.kesplus_sys_cache c
         ON c.cache_type = 'USER' AND c.cache_key = u.id || '_1'
 WHERE u.user_code IN ('2451001','2451002','2451003','2451004','2451005','2451006')
 ORDER BY u.user_code;