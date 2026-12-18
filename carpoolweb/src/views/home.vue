<template>
  <div class="welcome-page" v-loading="loading">
    <div class="welcome-hero">
      <div class="welcome-left">
        <div class="welcome-badge">校园高频拼车与信用履约系统 · KES Plus V3.1.7</div>
        <h1>你好，{{ profile.studentName || currentUserName || "同学" }}！</h1>
        <p>
          {{
            profile.found
              ? `${profile.college || "在校学生"} · 学号 ${profile.studentNo} · 当前账户状态：${
                  profile.accountStatus === "NORMAL" ? "正常履约" : "信用受限 (<60分)"
                }`
              : "管理员 / 开发视角：拥有全部业务模块、违约仲裁与过期车次清理权限。"
          }}
        </p>
      </div>
      <div class="credit-ring">
        <div class="ring-num">{{ profile.creditScore }}</div>
        <div class="ring-label">{{ profile.found ? "我的信用分" : "平台治理指数" }}</div>
      </div>
    </div>

    <div class="stat-strip">
      <div class="stat-box">
        <span class="stat-title">{{ profile.found ? "我发起的行程" : "全校累计行程" }}</span>
        <strong class="stat-val">{{ profile.myTrips }}</strong>
      </div>
      <div class="stat-box">
        <span class="stat-title">{{ profile.found ? "我的有效占座" : "全校有效占座" }}</span>
        <strong class="stat-val">{{ profile.myBookings }}</strong>
      </div>
      <div class="stat-box">
        <span class="stat-title">{{ profile.found ? "涉及待处理申诉" : "全校待仲裁申诉" }}</span>
        <strong class="stat-val warn">{{ profile.pendingDisputes }}</strong>
      </div>
    </div>

    <div class="nav-grid">
      <div class="nav-card" @click="go('/carpool/dashboard')">
        <div class="nav-icon teal">📊</div>
        <h3>实时拼车看板</h3>
        <p>ECharts 三维可视化（热门路线 / 高峰时段 / 状态占比）与快捷算价占座。</p>
      </div>
      <div class="nav-card" @click="go('/carpool/cp-trip')">
        <div class="nav-icon blue">🚗</div>
        <h3>拼车大厅</h3>
        <p>起终点字典筛选、价格区间与时段检索、发起行程与加入前动态算价。</p>
      </div>
      <div class="nav-card" @click="go('/carpool/cp-booking')">
        <div class="nav-icon green">🎫</div>
        <h3>占座订单</h3>
        <p>查询并管理占座记录，取消占座自动触发余座回滚与满员状态恢复。</p>
      </div>
      <div class="nav-card" @click="go('/carpool/cp-dispute')">
        <div class="nav-icon amber">⚖️</div>
        <h3>违约申诉仲裁</h3>
        <p>提交爽约申诉，管理员判定违约后自动扣减 20 信用分并记入信用流水。</p>
      </div>
    </div>

    <div class="arch-card">
      <h3>数据库核心特性一览</h3>
      <div class="arch-tags">
        <el-tag type="primary" effect="plain">6 张规范化业务表 (PK / FK / UNIQUE / CHECK / NOT NULL)</el-tag>
        <el-tag type="success" effect="plain">3 个复合索引</el-tag>
        <el-tag type="warning" effect="plain">2 个视图 (v_trip_hall / v_route_stats)</el-tag>
        <el-tag type="danger" effect="plain">6 个单事件触发器 (信用风控 / 扣座 / 回滚 / 仲裁扣分 / 信用流水同步)</el-tag>
        <el-tag type="info" effect="plain">1 个存储过程 + 6 个 PL/SQL 业务包 + 5 个自定义 JSONB 接口</el-tag>
        <el-tag type="success" effect="light">RBAC 角色 + 行级数据权限 (RLS)</el-tag>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from "vue";
import { useRouter } from "vue-router";
import { request, defineRouteMeta } from "@kesplus/kesplus";
import { useUserInfo } from "@@/plugin-login/store/index.js";

defineOptions({ name: "UserHome" });

defineRouteMeta({
  name: "home",
  title: "工作台",
  "keep-alive": true,
  icon: "HomeFilled",
  isAffix: true,
});

const router = useRouter();
const userInfo = useUserInfo();
const currentUserName = userInfo.value?.userName || userInfo.value?.username || "";

const loading = ref(false);
const profile = reactive({
  found: false,
  studentNo: "",
  studentName: currentUserName,
  college: "",
  creditScore: 100,
  accountStatus: "ADMIN",
  myTrips: 0,
  myBookings: 0,
  pendingDisputes: 0,
});

const go = (path) => {
  router.push(path);
};

onMounted(async () => {
  loading.value = true;
  try {
    const res = await request.get("/carpool/myProfile", {
      params: { studentNo: currentUserName },
      appPrefix: true,
    });
    if (res && typeof res === "object") {
      Object.assign(profile, res);
    }
  } catch {
    // 忽略未授权瞬时态，保持工作台友好展示
  } finally {
    loading.value = false;
  }
});
</script>

<style scoped>
.welcome-page {
  min-height: 100%;
  padding: 22px;
  background: #f1f5f9;
}

.welcome-hero {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
  padding: 28px 32px;
  border-radius: 18px;
  background: linear-gradient(135deg, #0f172a 0%, #0f766e 60%, #0284c7 100%);
  color: #f8fafc;
  box-shadow: 0 14px 30px rgba(15, 23, 42, 0.14);
  margin-bottom: 18px;
}

.welcome-badge {
  display: inline-block;
  font-size: 12px;
  padding: 4px 12px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.15);
  margin-bottom: 10px;
}

.welcome-left h1 {
  margin: 0;
  font-size: 28px;
  font-weight: 800;
}

.welcome-left p {
  margin: 8px 0 0;
  font-size: 14px;
  color: rgba(241, 245, 249, 0.88);
}

.credit-ring {
  width: 112px;
  height: 112px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.12);
  border: 4px solid #34d399;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  flex-shrink: 0;
}

.ring-num {
  font-size: 32px;
  font-weight: 800;
  line-height: 1;
}

.ring-label {
  font-size: 11px;
  margin-top: 4px;
  opacity: 0.9;
}

.stat-strip {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 16px;
  margin-bottom: 18px;
}

.stat-box {
  background: #ffffff;
  border-radius: 14px;
  padding: 18px 22px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.05);
}

.stat-title {
  font-size: 14px;
  color: #64748b;
}

.stat-val {
  font-size: 28px;
  font-weight: 800;
  color: #0f766e;
}

.stat-val.warn {
  color: #d97706;
}

.nav-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 16px;
  margin-bottom: 18px;
}

.nav-card {
  background: #ffffff;
  border-radius: 14px;
  padding: 22px;
  cursor: pointer;
  border: 1px solid #e2e8f0;
  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
  transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
}

.nav-card:hover {
  transform: translateY(-3px);
  border-color: #0d9488;
  box-shadow: 0 12px 24px rgba(13, 148, 136, 0.12);
}

.nav-icon {
  width: 46px;
  height: 46px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22px;
  margin-bottom: 12px;
}

.nav-icon.teal {
  background: #ccfbf1;
}
.nav-icon.blue {
  background: #e0f2fe;
}
.nav-icon.green {
  background: #dcfce7;
}
.nav-icon.amber {
  background: #fef3c7;
}

.nav-card h3 {
  margin: 0 0 8px;
  font-size: 16px;
  color: #0f172a;
}

.nav-card p {
  margin: 0;
  font-size: 13px;
  line-height: 1.5;
  color: #64748b;
}

.arch-card {
  background: #ffffff;
  border-radius: 14px;
  padding: 18px 22px;
  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.04);
}

.arch-card h3 {
  margin: 0 0 12px;
  font-size: 15px;
  color: #0f172a;
}

.arch-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

@media (max-width: 1100px) {
  .nav-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
  .stat-strip {
    grid-template-columns: 1fr;
  }
}
</style>
