<template>
  <KQueryList>
    <KQueryForm>
      <el-form-item label="出发地">
        <k-picker
          v-model="queryForm.startLocCode"
          placeholder="选择出发地"
          clearable
          style="width: 175px"
          :request-option="{
            url: '/base/cpLocation/list',
            method: 'get',
            appPrefix: true,
            label: 'locName',
            value: 'locCode',
            params: [],
          }"
        />
      </el-form-item>
      <el-form-item label="目的地">
        <k-picker
          v-model="queryForm.destLocCode"
          placeholder="选择目的地"
          clearable
          style="width: 175px"
          :request-option="{
            url: '/base/cpLocation/list',
            method: 'get',
            appPrefix: true,
            label: 'locName',
            value: 'locCode',
            params: [],
          }"
        />
      </el-form-item>
      <el-form-item label="关键词">
        <el-input v-model="queryForm.remark" placeholder="车次/目的地/备注模糊查" clearable style="width: 185px" />
      </el-form-item>
      <el-form-item label="状态">
        <el-select v-model="queryForm.tripStatus" placeholder="全部状态" clearable style="width: 130px">
          <el-option label="拼单中" value="OPEN" />
          <el-option label="已成团" value="FULL" />
          <el-option label="已完成" value="COMPLETED" />
          <el-option label="已过期" value="EXPIRED" />
        </el-select>
      </el-form-item>
      <el-form-item label="人均价区间">
        <div style="display: flex; align-items: center; gap: 6px">
          <el-input-number v-model="queryForm.avgPriceMin" :min="0" :controls="false" placeholder="最低 ¥" style="width: 90px" />
          <span>~</span>
          <el-input-number v-model="queryForm.avgPriceMax" :min="0" :controls="false" placeholder="最高 ¥" style="width: 90px" />
        </div>
      </el-form-item>
      <el-form-item label="出发时段">
        <el-date-picker
          v-model="departRange"
          type="datetimerange"
          value-format="YYYY-MM-DD HH:mm:ss"
          range-separator="至"
          start-placeholder="开始时间"
          end-placeholder="结束时间"
          style="width: 340px"
          @change="onRangeChange"
        />
      </el-form-item>
    </KQueryForm>

    <KQueryTable>
      <KTableBar title="拼车大厅" :columns="columns" @refresh="fetchData">
        <template #buttons>
          <el-button
            v-access="'carpool:trip:closeExpired'"
            type="warning"
            plain
            :icon="useRenderIcon('Brush')"
            @click="() => handleCloseExpired(fetchData)"
          >
            一键清理过期车次
          </el-button>
          <el-button
            v-access="'cpTrip:add'"
            type="primary"
            :icon="useRenderIcon('Plus')"
            @click="() => handleEdit({ title: '发起拼车行程', effect: fetchData })"
          >
            发起拼车
          </el-button>
        </template>
        <template #default="{ size, dynamicColumns }">
          <KTable
            border
            row-key="id"
            align-whole="center"
            show-overflow-tooltip
            table-layout="auto"
            :loading="loading"
            :size="size"
            height="100%"
            :data="listData"
            :columns="dynamicColumns"
            :pagination="pagination"
            :paginationSmall="size === 'small'"
            :header-cell-style="{
              background: 'var(--el-table-row-hover-bg-color)',
              color: 'var(--el-text-color-primary)',
            }"
            @page-size-change="handlePageSizeChange"
            @page-current-change="handleCurrentPageChange"
          >
            <template #route="{ row }">
              <div style="font-weight: 600; color: #1e293b">
                {{ row.startLocName }} <span style="color: #0ea5e9; margin: 0 4px">→</span> {{ row.destLocName }}
              </div>
            </template>
            <template #creator="{ row }">
              <span>{{ row.creatorName }}</span>
              <el-tag
                size="small"
                style="margin-left: 6px"
                :type="row.creatorCredit >= 80 ? 'success' : row.creatorCredit >= 60 ? 'warning' : 'danger'"
              >
                {{ row.creatorCredit }}分
              </el-tag>
            </template>
            <template #seats="{ row }">
              <span>{{ row.occupiedSeats }} / {{ row.totalSeats }} 人</span>
              <span style="color: #64748b; margin-left: 4px">(余 {{ row.remainSeats }})</span>
            </template>
            <template #avgPrice="{ row }">
              <span style="font-weight: 700; color: #0f766e">¥{{ Number(row.avgPrice || 0).toFixed(2) }}</span>
            </template>
            <template #tripStatus="{ row }">
              <el-tag :type="statusTypeMap[row.tripStatus] || 'info'" effect="light">
                {{ statusLabelMap[row.tripStatus] || row.tripStatus }}
              </el-tag>
            </template>
            <template #operation="{ row }">
              <el-button
                v-if="row.tripStatus === 'OPEN' && row.remainSeats > 0"
                v-access="'carpool:trip:quickJoin'"
                class="!m-0"
                link
                type="success"
                :size="size"
                :icon="useRenderIcon('Ticket')"
                @click="() => openJoinDialog(row)"
              >
                算价占座
              </el-button>
              <el-button
                v-access="'cpTrip:detail'"
                class="!m-0"
                link
                type="info"
                :size="size"
                :icon="useRenderIcon('View')"
                @click="() => handleView({ id: row.id, title: '行程详情', row })"
              >
                详情
              </el-button>
              <el-button
                v-access="'cpTrip:edit'"
                class="!m-0"
                link
                type="primary"
                :size="size"
                :icon="useRenderIcon('EditPen')"
                @click="() => handleEdit({ id: row.id, title: '编辑行程', row, effect: fetchData })"
              >
                编辑
              </el-button>
              <el-button
                v-access="'cpTrip:del'"
                class="!m-0"
                link
                type="danger"
                :size="size"
                :icon="useRenderIcon('Delete')"
                @click="() => handleDelete(row.id, fetchData)"
              >
                删除
              </el-button>
            </template>
          </KTable>
        </template>
      </KTableBar>
    </KQueryTable>

    <!-- 实时算价与快捷占座弹窗 -->
    <el-dialog v-model="joinDialogVisible" title="实时算价预览 & 快捷占座" width="520px" destroy-on-close>
      <div v-loading="previewLoading">
        <template v-if="previewData">
          <el-descriptions :column="2" border size="small" style="margin-bottom: 16px">
            <el-descriptions-item label="车次编号">{{ previewData.tripCode }}</el-descriptions-item>
            <el-descriptions-item label="出发时间">{{ previewData.departTime }}</el-descriptions-item>
            <el-descriptions-item label="起终点" :span="2">
              <strong>{{ previewData.startLocName }} → {{ previewData.destLocName }}</strong>
            </el-descriptions-item>
            <el-descriptions-item label="预估总价">¥{{ previewData.estTotalFee }}</el-descriptions-item>
            <el-descriptions-item label="当前余座">{{ previewData.remainSeats }} / {{ previewData.totalSeats }}</el-descriptions-item>
          </el-descriptions>

          <div
            style="
              display: grid;
              grid-template-columns: 1fr auto 1fr;
              align-items: center;
              gap: 12px;
              padding: 16px;
              border-radius: 12px;
              background: linear-gradient(135deg, #f0fdfa 0%, #eff6ff 100%);
              border: 1px solid #99f6e4;
              margin-bottom: 16px;
              text-align: center;
            "
          >
            <div>
              <div style="font-size: 12px; color: #64748b">当前 {{ previewData.currentPeople }} 人均价</div>
              <div style="font-size: 22px; font-weight: 700; color: #334155">¥{{ previewData.currentAvgPrice }}</div>
            </div>
            <div style="font-size: 20px; color: #0ea5e9; font-weight: 700">→</div>
            <div>
              <div style="font-size: 12px; color: #0f766e">加入后 {{ previewData.afterJoinPeople }} 人均价</div>
              <div style="font-size: 24px; font-weight: 800; color: #0f766e">¥{{ previewData.afterJoinAvgPrice }}</div>
              <el-tag size="small" type="success" effect="dark">立省 ¥{{ previewData.savingPerPerson }}/人</el-tag>
            </div>
          </div>

          <el-form label-width="96px">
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
                :max="Math.max(previewData.remainSeats, 1)"
                style="width: 160px"
              />
            </el-form-item>
          </el-form>
        </template>
      </div>
      <template #footer>
        <el-button @click="joinDialogVisible = false">取消</el-button>
        <el-button
          type="primary"
          :loading="joinSubmitting"
          :disabled="!previewData || previewData.remainSeats <= 0"
          @click="submitQuickJoin"
        >
          确认占座
        </el-button>
      </template>
    </el-dialog>
  </KQueryList>
</template>

<script setup>
import { ref, reactive } from "vue";
import { ElMessage } from "element-plus";
import { useRenderIcon, defineRouteMeta, access } from "@kesplus/kesplus";
import { usePageModel } from "@@/plugin-platform/utils/hooks";
import { useUserInfo } from "@@/plugin-login/store/index.js";
import { handleEdit, handleView, handleDelete, handleCloseExpired } from "./utils/hook";
import { pageApi, calcJoinPreviewApi, quickJoinTripApi } from "./utils/api";

defineOptions({ name: "CpTrip", handleEdit, handleView });

defineRouteMeta({
  title: "拼车大厅",
});

const statusLabelMap = {
  OPEN: "拼单中",
  FULL: "已成团",
  COMPLETED: "已完成",
  EXPIRED: "已过期",
};
const statusTypeMap = {
  OPEN: "success",
  FULL: "primary",
  COMPLETED: "info",
  EXPIRED: "danger",
};

const departRange = ref([]);
const onRangeChange = (val) => {
  queryForm.departTimeStart = val?.[0] || "";
  queryForm.departTimeEnd = val?.[1] || "";
};

const {
  queryForm,
  loading,
  listData,
  pagination,
  handlePageSizeChange,
  handleCurrentPageChange,
  fetchData,
} = usePageModel({
  queryForm: {
    startLocCode: "",
    destLocCode: "",
    remark: "",
    tripStatus: "",
    avgPriceMin: undefined,
    avgPriceMax: undefined,
    departTimeStart: "",
    departTimeEnd: "",
  },
  pageSize: 10,
  fetch: async (pager) => {
    const res = await pageApi({
      ...queryForm,
      pageIndex: pager.currentPage,
      pageSize: pager.pageSize,
    });
    return { totalElements: res?.totalElements ?? 0, content: res?.content || [] };
  },
  hasPermission: () => access.hasAccess("cpTrip:detail"),
});

access.hasAccess("cpTrip:detail") && fetchData();

const userInfo = useUserInfo();
const currentUserName = userInfo.value?.userName || userInfo.value?.username || "";
const isStudentNo = /^\d{4,}$/.test(currentUserName);
// 管理员（非学号账号）在算价占座弹窗中的默认乘车人学号，可在弹窗内改选
const DEFAULT_DEMO_PASSENGER_NO = "2451003";

const joinDialogVisible = ref(false);
const previewLoading = ref(false);
const joinSubmitting = ref(false);
const previewData = ref(null);
const joinForm = reactive({
  tripCode: "",
  passengerNo: isStudentNo ? currentUserName : DEFAULT_DEMO_PASSENGER_NO,
  seatCount: 1,
});

const openJoinDialog = async (row) => {
  joinForm.tripCode = row.tripCode;
  joinForm.seatCount = 1;
  joinForm.passengerNo = isStudentNo ? currentUserName : DEFAULT_DEMO_PASSENGER_NO;
  previewData.value = null;
  joinDialogVisible.value = true;
  previewLoading.value = true;
  try {
    const res = await calcJoinPreviewApi(row.tripCode);
    if (res?.status === "Success") {
      previewData.value = res;
    } else {
      ElMessage.error(res?.message || "算价预览失败");
    }
  } finally {
    previewLoading.value = false;
  }
};

const submitQuickJoin = async () => {
  if (!joinForm.passengerNo) {
    ElMessage.warning("请选择乘车人学号");
    return;
  }
  joinSubmitting.value = true;
  try {
    const res = await quickJoinTripApi({
      tripCode: joinForm.tripCode,
      passengerNo: joinForm.passengerNo,
      seatCount: joinForm.seatCount,
    });
    if (res?.status === "Success") {
      ElMessage.success(res.message || "占座成功！");
      joinDialogVisible.value = false;
      fetchData();
    } else {
      ElMessage.error(res?.message || "占座失败");
    }
  } finally {
    joinSubmitting.value = false;
  }
};

const columns = [
  { label: "车次编号", prop: "tripCode", align: "center", width: 135 },
  { label: "拼车路线", slot: "route", align: "left", minWidth: 230 },
  { label: "发起人 / 信用", slot: "creator", align: "center", width: 145 },
  { label: "出发时间", prop: "departTime", align: "center", width: 145 },
  { label: "上车/余座", slot: "seats", align: "center", width: 135 },
  { label: "实时人均", slot: "avgPrice", align: "center", width: 100 },
  { label: "状态", slot: "tripStatus", prop: "tripStatus", align: "center", width: 95 },
  { label: "备注", prop: "remark", align: "left", minWidth: 160 },
  { label: "操作", width: 250, align: "center", fixed: "right", slot: "operation", showOverflowTooltip: false },
];
</script>
