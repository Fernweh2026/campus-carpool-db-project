<template>
  <div class="cp-dashboard" v-loading="loading">
    <!-- 顶部品牌横幅 -->
    <div class="hero-bar">
      <div class="hero-left">
        <div class="live-pill">
          <span class="live-dot"></span>
          实时数据库直连 · KingbaseES V9
        </div>
        <h1 class="hero-title">校园高频拼车实时看板</h1>
        <p class="hero-sub">
          基于 <code>v_route_stats</code> / <code>v_trip_hall</code> 视图与自定义 JSONB 函数实时聚合，支持加入前动态算价与事务级快捷占座
        </p>
      </div>
      <div class="hero-actions">
        <el-button :icon="useRenderIcon('Refresh')" @click="loadStats" :loading="loading">
          刷新看板
        </el-button>
        <el-button
          v-access="'carpool:trip:closeExpired'"
          type="warning"
          :icon="useRenderIcon('Brush')"
          @click="handleCloseExpired"
        >
          清理过期车次
        </el-button>
        <el-button type="primary" :icon="useRenderIcon('Van')" @click="goTripHall">
          前往拼车大厅
        </el-button>
      </div>
    </div>

    <!-- 4 个 KPI 指标卡片 -->
    <div class="kpi-grid">
      <div class="kpi-card kpi-teal">
        <div class="kpi-label">累计发布车次</div>
        <div class="kpi-value">{{ kpi.totalTrips }}</div>
        <div class="kpi-foot">覆盖校门 / 高铁 / 机场 / 商圈</div>
      </div>
      <div class="kpi-card kpi-blue">
        <div class="kpi-label">当前拼单中 (OPEN)</div>
        <div class="kpi-value">{{ kpi.activeTrips }}</div>
        <div class="kpi-foot">随时可加入分摊车费</div>
      </div>
      <div class="kpi-card kpi-amber">
        <div class="kpi-label">综合成团率</div>
        <div class="kpi-value">{{ kpi.formRate }}<span class="kpi-unit">%</span></div>
        <div class="kpi-foot">已成团 / 已完成 {{ kpi.formedTrips }} 单</div>
      </div>
      <div class="kpi-card kpi-indigo">
        <div class="kpi-label">累计拼车人次</div>
        <div class="kpi-value">{{ kpi.totalRiders }}</div>
        <div class="kpi-foot">全校已占座人数实时汇总</div>
      </div>
    </div>

    <!-- 3 张响应式 ECharts 5.5.1 图表 -->
    <div class="chart-grid">
      <div class="panel-card chart-wide">
        <div class="panel-head">
          <h3>热门拼车路线 Top 5</h3>
          <span class="panel-tag">柱状图 · 悬浮查看均价</span>
        </div>
        <div ref="routeChartRef" class="chart-box"></div>
      </div>
      <div class="panel-card">
        <div class="panel-head">
          <h3>每日出发高峰时段</h3>
          <span class="panel-tag">趋势折线</span>
        </div>
        <div ref="hourChartRef" class="chart-box"></div>
      </div>
      <div class="panel-card">
        <div class="panel-head">
          <h3>车次状态占比</h3>
          <span class="panel-tag">状态环形图</span>
        </div>
        <div ref="statusChartRef" class="chart-box"></div>
      </div>
    </div>

    <!-- 即将出发 / 正在拼单车次卡片流 -->
    <div class="panel-card stream-section">
      <div class="panel-head">
        <div>
          <h3>正在拼单 / 即将发车</h3>
          <p class="stream-desc">点击「实时算价 & 快捷占座」即时对比加入前后的平摊车费变化，确认后触发数据库扣座与满员成团联动</p>
        </div>
        <span class="panel-tag">{{ urgentTrips.length }} 条活跃车次</span>
      </div>

      <el-empty v-if="!urgentTrips.length" description="暂无待发车次，快去拼车大厅发起一趟吧" />

      <div v-else class="trip-grid">
        <div
          v-for="trip in urgentTrips"
          :key="trip.tripCode"
          class="trip-card"
          :class="{ 'is-full': trip.tripStatus === 'FULL' }"
        >
          <div class="trip-top">
            <span class="trip-code">{{ trip.tripCode }}</span>
            <el-tag
              size="small"
              :type="trip.tripStatus === 'OPEN' ? 'success' : 'primary'"
              effect="light"
            >
              {{ trip.tripStatus === "OPEN" ? "拼单中" : "已成团" }}
            </el-tag>
          </div>

          <div class="trip-route">
            <span>{{ trip.startLocName }}</span>
            <span class="route-arrow">→</span>
            <span>{{ trip.destLocName }}</span>
          </div>

          <div class="trip-meta">
            <span>出发：{{ trip.departTime }}</span>
            <span class="credit-pill" :class="creditClass(trip.creatorCredit)">
              {{ trip.creatorName }} · 信用 {{ trip.creatorCredit }}
            </span>
          </div>

          <div class="seat-bar-wrap">
            <div class="seat-text">
              <span>已占 {{ trip.occupiedSeats }} / {{ trip.totalSeats }} 座</span>
              <span>余座 <strong>{{ trip.remainSeats }}</strong></span>
            </div>
            <el-progress
              :percentage="Math.min(Math.round((trip.occupiedSeats / Math.max(trip.totalSeats, 1)) * 100), 100)"
              :show-text="false"
              :stroke-width="8"
              :status="trip.tripStatus === 'FULL' ? 'success' : ''"
            />
          </div>

          <div class="trip-remark">{{ trip.remark || "准点出发，欢迎顺路同学一起拼车" }}</div>

          <div class="trip-bottom">
            <div class="price-box">
              <span class="price-symbol">¥</span>
              <span class="price-num">{{ Number(trip.avgPrice || 0).toFixed(2) }}</span>
              <span class="price-unit">/ 人</span>
            </div>
            <el-button
              v-if="trip.tripStatus === 'OPEN' && trip.remainSeats > 0"
              v-access="'carpool:trip:quickJoin'"
              type="primary"
              size="small"
              round
              @click="openPreview(trip)"
            >
              实时算价 & 占座
            </el-button>
            <el-button
              v-else
              size="small"
              round
              plain
              @click="openPreview(trip)"
            >
              查看详情
            </el-button>
          </div>
        </div>
      </div>
    </div>

    <!-- 实时算价预览与快捷占座弹窗 -->
    <el-dialog v-model="dialogVisible" title="实时算价预览 & 快捷占座" width="540px" destroy-on-close>
      <div v-loading="previewLoading">
        <template v-if="preview">
          <div class="pv-route">
            <div class="pv-route-title">{{ preview.startLocName }} → {{ preview.destLocName }}</div>
            <div class="pv-route-meta">
              {{ preview.tripCode }} · 出发 {{ preview.departTime }} · 发起人 {{ preview.creatorName }} ({{ preview.creatorCredit }}分)
            </div>
          </div>

          <div class="pv-compare">
            <div class="pv-col">
              <div class="pv-cap">当前 {{ preview.currentPeople }} 人均价</div>
              <div class="pv-money">¥{{ Number(preview.currentAvgPrice || 0).toFixed(2) }}</div>
            </div>
            <div class="pv-arrow">⇒</div>
            <div class="pv-col pv-col-after">
              <div class="pv-cap">
                {{ preview.remainSeats > 0 ? `加入后 ${preview.afterJoinPeople} 人均价` : "该车次已满员" }}
              </div>
              <div class="pv-money pv-highlight">¥{{ Number(preview.afterJoinAvgPrice || 0).toFixed(2) }}</div>
              <el-tag v-if="preview.remainSeats > 0" size="small" type="success" effect="dark">
                每人立省 ¥{{ Number(preview.savingPerPerson || 0).toFixed(2) }}
              </el-tag>
            </div>
          </div>

          <el-alert
            v-if="preview.remainSeats <= 0"
            title="当前车次已满员 (FULL)，如需加入可前往拼车大厅查看其他车次或等待他人取消释放余座。"
            type="info"
            :closable="false"
            show-icon
            style="margin-bottom: 14px"
          />

          <el-form v-else label-width="100px">
            <el-form-item label="乘车人学号">
              <k-picker
                v-model="joinForm.passengerNo"
                placeholder="请选择乘车学生"
                style="width: 100%"
                :request-option="{
                  url: '/base/cpStudent/list',
                  method: 'get',
                  appPrefix: true,
                  label: 'studentName',
                  value: 'studentNo',
                  params: [],
                }"
              />
            </el-form-item>
            <el-form-item label="占座数量">
              <el-input-number
                v-model="joinForm.seatCount"
                :min="1"
                :max="Math.max(preview.remainSeats, 1)"
                style="width: 160px"
              />
              <span style="margin-left: 10px; font-size: 12px; color: #64748b">
                （当前剩余 {{ preview.remainSeats }} 座；低信用分 &lt;60 将被触发器拦截）
              </span>
            </el-form-item>
          </el-form>
        </template>
      </div>
      <template #footer>
        <el-button @click="dialogVisible = false">关闭</el-button>
        <el-button
          v-if="preview && preview.remainSeats > 0"
          type="primary"
          :loading="submitting"
          @click="confirmJoin"
        >
          确认占座并刷新看板
        </el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, onBeforeUnmount, nextTick } from "vue";
import { useRouter } from "vue-router";
import { ElMessage, ElMessageBox } from "element-plus";
import * as echarts from "echarts";
import { request, useRenderIcon, defineRouteMeta } from "@kesplus/kesplus";
import { useUserInfo } from "@@/plugin-login/store/index.js";

defineOptions({ name: "CarpoolDashboard" });

defineRouteMeta({
  title: "实时拼车看板",
  icon: "DataAnalysis",
  "keep-alive": true,
});

const router = useRouter();
const userInfo = useUserInfo();
const currentUserName = userInfo.value?.userName || userInfo.value?.username || "";
const isStudentNo = /^\d{4,}$/.test(currentUserName);
// 管理员（非学号账号）在快捷占座弹窗中的默认乘车人学号，可在弹窗内改选
const DEFAULT_DEMO_PASSENGER_NO = "2451003";

const loading = ref(false);
const kpi = reactive({
  totalTrips: 0,
  activeTrips: 0,
  formedTrips: 0,
  formRate: 0,
  totalRiders: 0,
});
const topRoutes = ref([]);
const hourSeries = ref([]);
const statusDist = ref([]);
const urgentTrips = ref([]);

const routeChartRef = ref();
const hourChartRef = ref();
const statusChartRef = ref();
let routeChart = null;
let hourChart = null;
let statusChart = null;
let resizeObserver = null;

const statusNameMap = {
  OPEN: "拼单中",
  FULL: "已成团",
  COMPLETED: "已完成",
  EXPIRED: "已过期",
};

const creditClass = (score) => {
  if (score >= 80) return "credit-high";
  if (score >= 60) return "credit-mid";
  return "credit-low";
};

const renderCharts = () => {
  if (routeChartRef.value) {
    if (!routeChart) routeChart = echarts.init(routeChartRef.value);
    const routes = topRoutes.value || [];
    routeChart.setOption({
      tooltip: {
        trigger: "axis",
        axisPointer: { type: "shadow" },
        formatter: (params) => {
          const idx = params?.[0]?.dataIndex ?? 0;
          const item = routes[idx];
          if (!item) return "";
          return `${item.routeName}<br/>车次：<b>${item.tripCount}</b> 趟<br/>平均人均：<b>¥${Number(item.avgPrice || 0).toFixed(2)}</b>`;
        },
      },
      grid: { left: 16, right: 24, top: 20, bottom: 20, containLabel: true },
      xAxis: { type: "value", minInterval: 1, splitLine: { lineStyle: { type: "dashed", color: "#e2e8f0" } } },
      yAxis: {
        type: "category",
        inverse: true,
        data: routes.map((r) => r.routeName),
        axisLabel: { width: 170, overflow: "truncate", color: "#334155", fontSize: 12 },
      },
      series: [
        {
          name: "车次数量",
          type: "bar",
          barWidth: 20,
          data: routes.map((r) => r.tripCount),
          itemStyle: {
            borderRadius: [0, 8, 8, 0],
            color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
              { offset: 0, color: "#0d9488" },
              { offset: 1, color: "#0284c7" },
            ]),
          },
          label: { show: true, position: "right", color: "#0f766e", fontWeight: 600 },
        },
      ],
    });
  }

  if (hourChartRef.value) {
    if (!hourChart) hourChart = echarts.init(hourChartRef.value);
    const hours = hourSeries.value || [];
    hourChart.setOption({
      tooltip: { trigger: "axis" },
      grid: { left: 14, right: 16, top: 24, bottom: 22, containLabel: true },
      xAxis: {
        type: "category",
        boundaryGap: false,
        data: hours.map((h) => h.hourLabel),
        axisLabel: { color: "#475569", fontSize: 11 },
      },
      yAxis: { type: "value", minInterval: 1, splitLine: { lineStyle: { type: "dashed", color: "#e2e8f0" } } },
      series: [
        {
          name: "出发车次",
          type: "line",
          smooth: true,
          symbolSize: 7,
          data: hours.map((h) => h.tripCount),
          lineStyle: { width: 3, color: "#0284c7" },
          itemStyle: { color: "#0284c7" },
          areaStyle: {
            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: "rgba(2,132,199,0.28)" },
              { offset: 1, color: "rgba(2,132,199,0.02)" },
            ]),
          },
        },
      ],
    });
  }

  if (statusChartRef.value) {
    if (!statusChart) statusChart = echarts.init(statusChartRef.value);
    const dist = statusDist.value || [];
    const colorMap = {
      OPEN: "#10b981",
      FULL: "#0284c7",
      COMPLETED: "#6366f1",
      EXPIRED: "#94a3b8",
    };
    statusChart.setOption({
      tooltip: { trigger: "item", formatter: "{b}: {c} 趟 ({d}%)" },
      legend: { bottom: 0, icon: "circle", textStyle: { color: "#475569", fontSize: 12 } },
      series: [
        {
          name: "车次状态",
          type: "pie",
          radius: ["48%", "72%"],
          center: ["50%", "44%"],
          avoidLabelOverlap: true,
          itemStyle: { borderRadius: 6, borderColor: "#fff", borderWidth: 2 },
          label: { show: false },
          emphasis: { label: { show: true, fontSize: 14, fontWeight: "bold" } },
          data: dist.map((d) => ({
            name: statusNameMap[d.status] || d.status,
            value: d.count,
            itemStyle: { color: colorMap[d.status] || "#64748b" },
          })),
        },
      ],
    });
  }
};

const loadStats = async () => {
  loading.value = true;
  try {
    const res = await request.get("/carpool/dashboardStats", { appPrefix: true });
    if (res?.kpi) {
      Object.assign(kpi, res.kpi);
    }
    topRoutes.value = res?.topRoutes || [];
    hourSeries.value = res?.hourSeries || [];
    statusDist.value = res?.statusDist || [];
    urgentTrips.value = res?.urgentTrips || [];
    await nextTick();
    renderCharts();
  } finally {
    loading.value = false;
  }
};

const handleResize = () => {
  routeChart?.resize();
  hourChart?.resize();
  statusChart?.resize();
};

const goTripHall = () => {
  router.push("/carpool/cp-trip");
};

const handleCloseExpired = async () => {
  await ElMessageBox.confirm(
    "将调用存储过程 sp_close_expired_trips 批量归档已过出发时间的车次，是否立即执行？",
    "一键清理过期车次",
    { showCancelButton: true, type: "warning" }
  );
  const res = await request.post("/carpool/runCloseExpired", {}, { appPrefix: true });
  if (res?.status === "Success") {
    ElMessage.success(res.message || `已清理 ${res.closedCount ?? 0} 条过期车次`);
    loadStats();
  } else {
    ElMessage.error(res?.message || "清理失败");
  }
};

// 实时算价预览与快捷占座弹窗
const dialogVisible = ref(false);
const previewLoading = ref(false);
const submitting = ref(false);
const preview = ref(null);
const joinForm = reactive({
  tripCode: "",
  passengerNo: isStudentNo ? currentUserName : DEFAULT_DEMO_PASSENGER_NO,
  seatCount: 1,
});

const openPreview = async (trip) => {
  joinForm.tripCode = trip.tripCode;
  joinForm.seatCount = 1;
  joinForm.passengerNo = isStudentNo ? currentUserName : DEFAULT_DEMO_PASSENGER_NO;
  preview.value = null;
  dialogVisible.value = true;
  previewLoading.value = true;
  try {
    const res = await request.get("/carpool/calcJoinPreview", {
      params: { tripCode: trip.tripCode },
      appPrefix: true,
    });
    if (res?.status === "Success") {
      preview.value = res;
    } else {
      ElMessage.error(res?.message || "获取算价预览失败");
    }
  } finally {
    previewLoading.value = false;
  }
};

const confirmJoin = async () => {
  if (!joinForm.passengerNo) {
    ElMessage.warning("请选择乘车人学号");
    return;
  }
  submitting.value = true;
  try {
    const res = await request.post(
      "/carpool/quickJoinTrip",
      {
        tripCode: joinForm.tripCode,
        passengerNo: joinForm.passengerNo,
        seatCount: joinForm.seatCount,
      },
      { appPrefix: true }
    );
    if (res?.status === "Success") {
      ElMessage.success(res.message || "占座成功！看板数据已实时刷新");
      dialogVisible.value = false;
      loadStats();
    } else {
      ElMessage.error(res?.message || "占座失败");
    }
  } finally {
    submitting.value = false;
  }
};

onMounted(() => {
  loadStats();
  window.addEventListener("resize", handleResize);
  if (typeof ResizeObserver !== "undefined") {
    resizeObserver = new ResizeObserver(handleResize);
    if (routeChartRef.value) resizeObserver.observe(routeChartRef.value);
    if (hourChartRef.value) resizeObserver.observe(hourChartRef.value);
    if (statusChartRef.value) resizeObserver.observe(statusChartRef.value);
  }
});

onBeforeUnmount(() => {
  window.removeEventListener("resize", handleResize);
  resizeObserver?.disconnect();
  routeChart?.dispose();
  hourChart?.dispose();
  statusChart?.dispose();
});
</script>

<style scoped>
.cp-dashboard {
  min-height: 100%;
  padding: 20px;
  background: #f1f5f9;
  color: #0f172a;
}

.hero-bar {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  align-items: center;
  gap: 16px;
  padding: 22px 26px;
  border-radius: 16px;
  background: linear-gradient(135deg, #0f172a 0%, #115e59 55%, #0369a1 100%);
  color: #f8fafc;
  box-shadow: 0 12px 28px rgba(15, 23, 42, 0.14);
  margin-bottom: 18px;
}

.live-pill {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 4px 12px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.14);
  font-size: 12px;
  margin-bottom: 8px;
}

.live-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #34d399;
  box-shadow: 0 0 0 4px rgba(52, 211, 153, 0.25);
}

.hero-title {
  margin: 0;
  font-size: 24px;
  font-weight: 800;
  letter-spacing: 0.4px;
}

.hero-sub {
  margin: 6px 0 0;
  font-size: 13px;
  color: rgba(241, 245, 249, 0.85);
}

.hero-sub code {
  background: rgba(255, 255, 255, 0.16);
  padding: 1px 6px;
  border-radius: 4px;
}

.hero-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.kpi-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 16px;
  margin-bottom: 18px;
}

.kpi-card {
  background: #ffffff;
  border-radius: 14px;
  padding: 18px 20px;
  border-left: 4px solid #0d9488;
  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.05);
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.kpi-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 10px 22px rgba(15, 23, 42, 0.08);
}

.kpi-teal {
  border-left-color: #0d9488;
}
.kpi-blue {
  border-left-color: #0284c7;
}
.kpi-amber {
  border-left-color: #f59e0b;
}
.kpi-indigo {
  border-left-color: #6366f1;
}

.kpi-label {
  font-size: 13px;
  color: #64748b;
}

.kpi-value {
  font-size: 32px;
  font-weight: 800;
  margin: 6px 0;
  color: #0f172a;
}

.kpi-unit {
  font-size: 18px;
  margin-left: 2px;
  color: #64748b;
}

.kpi-foot {
  font-size: 12px;
  color: #94a3b8;
}

.chart-grid {
  display: grid;
  grid-template-columns: 1.45fr 1fr 0.95fr;
  gap: 16px;
  margin-bottom: 18px;
}

.panel-card {
  background: #ffffff;
  border-radius: 14px;
  padding: 16px 18px;
  box-shadow: 0 4px 14px rgba(15, 23, 42, 0.05);
}

.panel-head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 12px;
  margin-bottom: 12px;
}

.panel-head h3 {
  margin: 0;
  font-size: 16px;
  font-weight: 700;
  color: #0f172a;
}

.panel-tag {
  font-size: 12px;
  color: #0f766e;
  background: #f0fdfa;
  border: 1px solid #99f6e4;
  padding: 2px 10px;
  border-radius: 999px;
  white-space: nowrap;
}

.chart-box {
  width: 100%;
  height: 270px;
}

.stream-desc {
  margin: 4px 0 0;
  font-size: 12px;
  color: #64748b;
}

.trip-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(290px, 1fr));
  gap: 14px;
}

.trip-card {
  display: flex;
  flex-direction: column;
  gap: 10px;
  padding: 16px;
  border-radius: 12px;
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
}

.trip-card:hover {
  transform: translateY(-2px);
  border-color: #0d9488;
  box-shadow: 0 8px 20px rgba(13, 148, 136, 0.12);
}

.trip-card.is-full {
  background: #f1f5f9;
  opacity: 0.92;
}

.trip-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.trip-code {
  font-family: ui-monospace, SFMono-Regular, Consolas, monospace;
  font-size: 12px;
  color: #475569;
  font-weight: 600;
}

.trip-route {
  font-size: 15px;
  font-weight: 700;
  color: #0f172a;
  line-height: 1.4;
}

.route-arrow {
  color: #0284c7;
  margin: 0 6px;
}

.trip-meta {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  align-items: center;
  gap: 6px;
  font-size: 12px;
  color: #475569;
}

.credit-pill {
  padding: 2px 8px;
  border-radius: 999px;
  font-weight: 600;
  font-size: 11px;
}
.credit-high {
  background: #dcfce7;
  color: #166534;
}
.credit-mid {
  background: #fef3c7;
  color: #92400e;
}
.credit-low {
  background: #fee2e2;
  color: #991b1b;
}

.seat-text {
  display: flex;
  justify-content: space-between;
  font-size: 12px;
  color: #475569;
  margin-bottom: 4px;
}

.trip-remark {
  font-size: 12px;
  color: #64748b;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.trip-bottom {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: auto;
  padding-top: 6px;
  border-top: 1px dashed #cbd5e1;
}

.price-box {
  color: #0f766e;
  font-weight: 800;
}

.price-symbol {
  font-size: 13px;
}
.price-num {
  font-size: 22px;
  margin: 0 2px;
}
.price-unit {
  font-size: 12px;
  color: #64748b;
  font-weight: 500;
}

.pv-route {
  margin-bottom: 14px;
}
.pv-route-title {
  font-size: 17px;
  font-weight: 700;
  color: #0f172a;
}
.pv-route-meta {
  font-size: 12px;
  color: #64748b;
  margin-top: 4px;
}

.pv-compare {
  display: grid;
  grid-template-columns: 1fr auto 1fr;
  align-items: center;
  gap: 12px;
  padding: 18px;
  border-radius: 14px;
  background: linear-gradient(135deg, #f0fdfa 0%, #eff6ff 100%);
  border: 1px solid #99f6e4;
  margin-bottom: 16px;
  text-align: center;
}

.pv-cap {
  font-size: 12px;
  color: #475569;
  margin-bottom: 4px;
}

.pv-money {
  font-size: 24px;
  font-weight: 800;
  color: #334155;
}

.pv-highlight {
  font-size: 28px;
  color: #0f766e;
}

.pv-arrow {
  font-size: 22px;
  color: #0284c7;
  font-weight: 700;
}

@media (max-width: 1200px) {
  .kpi-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
  .chart-grid {
    grid-template-columns: 1fr;
  }
}
</style>
