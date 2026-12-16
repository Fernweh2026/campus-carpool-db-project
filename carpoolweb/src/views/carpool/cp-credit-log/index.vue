<template>
  <KQueryList>
    <KQueryForm>
      <el-form-item label="学号">
        <el-input v-model="queryForm.studentNo" placeholder="模糊搜索学号" clearable />
      </el-form-item>
      <el-form-item label="原因关键词">
        <el-input v-model="queryForm.reason" placeholder="模糊搜索原因" clearable />
      </el-form-item>
    </KQueryForm>
    <KQueryTable>
      <KTableBar title="信用变动流水" :columns="columns" @refresh="fetchData">
        <template #buttons>
          <el-button
            v-access="'cpCreditLog:add'"
            type="primary"
            :icon="useRenderIcon('Plus')"
            @click="() => handleEdit({ title: '补录信用流水', effect: fetchData })"
          >
            补录流水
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
            <template #delta="{ row }">
              <el-tag :type="Number(row.delta) >= 0 ? 'success' : 'danger'" effect="dark">
                {{ Number(row.delta) > 0 ? `+${row.delta}` : row.delta }}
              </el-tag>
            </template>
            <template #currentCredit="{ row }">
              <span
                :style="{
                  fontWeight: 700,
                  color:
                    row.currentCredit >= 80
                      ? '#16a34a'
                      : row.currentCredit >= 60
                        ? '#d97706'
                        : '#dc2626',
                }"
              >
                {{ row.currentCredit }} 分
              </span>
            </template>
            <template #operation="{ row }">
              <el-button
                v-access="'cpCreditLog:detail'"
                class="!m-0"
                link
                type="info"
                :size="size"
                :icon="useRenderIcon('View')"
                @click="() => handleView({ id: row.id, title: '流水详情', row })"
              >
                详情
              </el-button>
              <el-button
                v-access="'cpCreditLog:del'"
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
import { handleEdit, handleView, handleDelete } from "./utils/hook";
import { pageApi } from "./utils/api";

defineOptions({ name: "CpCreditLog", handleEdit, handleView });

defineRouteMeta({
  title: "信用变动流水",
});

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
    studentNo: "",
    reason: "",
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
  hasPermission: () => access.hasAccess("cpCreditLog:detail"),
});

access.hasAccess("cpCreditLog:detail") && fetchData();

const columns = [
  { label: "流水编号", prop: "logCode", align: "center", width: 155 },
  { label: "学号", prop: "studentNo", align: "center", width: 115 },
  { label: "姓名", prop: "studentName", align: "center", width: 100 },
  { label: "当前信用分", slot: "currentCredit", prop: "currentCredit", align: "center", width: 110 },
  { label: "分值变动", slot: "delta", prop: "delta", align: "center", width: 100 },
  { label: "关联申诉", prop: "disputeCode", align: "center", width: 145 },
  { label: "变动原因", prop: "reason", align: "left", minWidth: 230 },
  { label: "记录时间", prop: "createdAt", align: "center", width: 150 },
  { label: "操作", width: 150, align: "center", fixed: "right", slot: "operation", showOverflowTooltip: false },
];
</script>
