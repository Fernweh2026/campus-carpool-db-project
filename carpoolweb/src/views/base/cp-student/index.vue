<template>
  <KQueryList>
    <KQueryForm>
      <el-form-item label="学号">
        <el-input v-model="queryForm.studentNo" placeholder="模糊搜索学号" clearable />
      </el-form-item>
      <el-form-item label="姓名">
        <el-input v-model="queryForm.studentName" placeholder="模糊搜索姓名" clearable />
      </el-form-item>
      <el-form-item label="状态">
        <el-select v-model="queryForm.accountStatus" placeholder="全部状态" clearable style="width: 150px">
          <el-option label="正常" value="NORMAL" />
          <el-option label="受限" value="RESTRICTED" />
        </el-select>
      </el-form-item>
    </KQueryForm>
    <KQueryTable>
      <KTableBar title="学生信用档案" :columns="columns" @refresh="fetchData">
        <template #buttons>
          <el-button
            v-access="'cpStudent:add'"
            type="primary"
            :icon="useRenderIcon('Plus')"
            @click="() => handleEdit({ title: '新增学生档案', effect: fetchData })"
          >
            新增学生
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
            <template #creditScore="{ row }">
              <div style="display: flex; align-items: center; gap: 8px; padding: 0 6px">
                <el-progress
                  :percentage="Math.min(Math.max(Number(row.creditScore || 0), 0), 100)"
                  :stroke-width="10"
                  :status="
                    row.creditScore >= 80
                      ? 'success'
                      : row.creditScore >= 60
                        ? 'warning'
                        : 'exception'
                  "
                  style="flex: 1"
                />
              </div>
            </template>
            <template #accountStatus="{ row }">
              <el-tag :type="row.accountStatus === 'NORMAL' ? 'success' : 'danger'" effect="light">
                {{ row.accountStatus === "NORMAL" ? "正常" : "信用受限" }}
              </el-tag>
            </template>
            <template #operation="{ row }">
              <el-button
                v-access="'cpStudent:detail'"
                class="!m-0"
                link
                type="info"
                :size="size"
                :icon="useRenderIcon('View')"
                @click="() => handleView({ id: row.id, title: '查看学生档案', row })"
              >
                详情
              </el-button>
              <el-button
                v-access="'cpStudent:edit'"
                class="!m-0"
                link
                type="primary"
                :size="size"
                :icon="useRenderIcon('EditPen')"
                @click="
                  () =>
                    handleEdit({ id: row.id, title: '编辑学生档案', row, effect: fetchData })
                "
              >
                编辑
              </el-button>
              <el-button
                v-access="'cpStudent:del'"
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
import { handleEdit, handleView, handleDelete } from "./utils/hook";
import { pageApi } from "./utils/api";
import { usePageModel } from "@@/plugin-platform/utils/hooks";

defineOptions({ name: "CpStudent", handleEdit, handleView });

defineRouteMeta({
  title: "学生信用档案",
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
    studentName: "",
    accountStatus: "",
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
  hasPermission: () => access.hasAccess("cpStudent:detail"),
});

access.hasAccess("cpStudent:detail") && fetchData();

const columns = [
  { label: "序号", type: "index", width: 60, showOverflowTooltip: false },
  { label: "学号", prop: "studentNo", align: "center", width: 120 },
  { label: "姓名", prop: "studentName", align: "center", width: 110 },
  { label: "联系电话", prop: "phone", align: "center", width: 135 },
  { label: "学院", prop: "college", align: "center", minWidth: 160 },
  { label: "信用分", prop: "creditScore", slot: "creditScore", align: "center", width: 180 },
  { label: "状态", prop: "accountStatus", slot: "accountStatus", align: "center", width: 110 },
  { label: "建档时间", prop: "createdAt", align: "center", width: 150 },
  { label: "操作", width: 210, align: "center", fixed: "right", slot: "operation", showOverflowTooltip: false },
];
</script>
