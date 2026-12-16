<template>
  <KQueryList>
    <KQueryForm>
      <el-form-item label="车次编号">
        <el-input v-model="queryForm.tripCode" placeholder="模糊搜索车次" clearable />
      </el-form-item>
      <el-form-item label="被投诉学号">
        <el-input v-model="queryForm.targetNo" placeholder="模糊搜索学号" clearable />
      </el-form-item>
      <el-form-item label="原因关键词">
        <el-input v-model="queryForm.reason" placeholder="模糊搜索原因" clearable />
      </el-form-item>
      <el-form-item label="仲裁状态">
        <el-select v-model="queryForm.disputeStatus" placeholder="全部" clearable style="width: 140px">
          <el-option label="待处理" value="PENDING" />
          <el-option label="判定违约" value="APPROVED" />
          <el-option label="已驳回" value="REJECTED" />
        </el-select>
      </el-form-item>
    </KQueryForm>
    <KQueryTable>
      <KTableBar title="违约申诉仲裁" :columns="columns" @refresh="fetchData">
        <template #buttons>
          <el-button
            v-access="'cpDispute:add'"
            type="primary"
            :icon="useRenderIcon('Plus')"
            @click="() => handleEdit({ title: '发起违约申诉', effect: fetchData })"
          >
            发起申诉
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
            <template #target="{ row }">
              <span>{{ row.targetName }} ({{ row.targetNo }})</span>
              <el-tag
                size="small"
                style="margin-left: 6px"
                :type="row.targetCredit >= 80 ? 'success' : row.targetCredit >= 60 ? 'warning' : 'danger'"
              >
                {{ row.targetCredit }}分
              </el-tag>
            </template>
            <template #disputeStatus="{ row }">
              <el-tag :type="statusTypeMap[row.disputeStatus] || 'info'">
                {{ statusLabelMap[row.disputeStatus] || row.disputeStatus }}
              </el-tag>
            </template>
            <template #operation="{ row }">
              <el-button
                v-if="row.disputeStatus === 'PENDING'"
                v-access="'cpDispute:arbitrate'"
                class="!m-0"
                link
                type="danger"
                :size="size"
                :icon="useRenderIcon('CircleCheck')"
                @click="() => handleArbitrate(row, 'APPROVED', fetchData)"
              >
                判定违约
              </el-button>
              <el-button
                v-if="row.disputeStatus === 'PENDING'"
                v-access="'cpDispute:arbitrate'"
                class="!m-0"
                link
                type="warning"
                :size="size"
                :icon="useRenderIcon('CircleClose')"
                @click="() => handleArbitrate(row, 'REJECTED', fetchData)"
              >
                驳回
              </el-button>
              <el-button
                v-access="'cpDispute:detail'"
                class="!m-0"
                link
                type="info"
                :size="size"
                :icon="useRenderIcon('View')"
                @click="() => handleView({ id: row.id, title: '申诉详情', row })"
              >
                详情
              </el-button>
              <el-button
                v-access="'cpDispute:del'"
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
  </KQueryList>
</template>

<script setup>
import { useRenderIcon, defineRouteMeta, access } from "@kesplus/kesplus";
import { usePageModel } from "@@/plugin-platform/utils/hooks";
import { handleEdit, handleView, handleDelete, handleArbitrate } from "./utils/hook";
import { pageApi } from "./utils/api";

defineOptions({ name: "CpDispute", handleEdit, handleView });

defineRouteMeta({
  title: "违约申诉仲裁",
});

const statusLabelMap = {
  PENDING: "待处理",
  APPROVED: "判定违约",
  REJECTED: "已驳回",
};
const statusTypeMap = {
  PENDING: "warning",
  APPROVED: "danger",
  REJECTED: "info",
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
    tripCode: "",
    targetNo: "",
    reason: "",
    disputeStatus: "",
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
  hasPermission: () => access.hasAccess("cpDispute:detail"),
});

access.hasAccess("cpDispute:detail") && fetchData();

const columns = [
  { label: "申诉编号", prop: "disputeCode", align: "center", width: 145 },
  { label: "车次编号", prop: "tripCode", align: "center", width: 130 },
  { label: "申诉人", prop: "reporterName", align: "center", width: 95 },
  { label: "被投诉人 / 当前分", slot: "target", align: "center", width: 205 },
  { label: "违约原因", prop: "reason", align: "left", minWidth: 180 },
  { label: "状态", slot: "disputeStatus", prop: "disputeStatus", align: "center", width: 100 },
  { label: "仲裁说明", prop: "adminNote", align: "left", minWidth: 150 },
  { label: "处理时间", prop: "handledAt", align: "center", width: 145 },
  { label: "操作", width: 250, align: "center", fixed: "right", slot: "operation", showOverflowTooltip: false },
];
</script>
