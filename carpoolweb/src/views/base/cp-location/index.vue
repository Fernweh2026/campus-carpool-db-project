<template>
  <KQueryList>
    <KQueryForm>
      <el-form-item label="编码">
        <el-input v-model="queryForm.locCode" placeholder="模糊搜索编码" clearable />
      </el-form-item>
      <el-form-item label="地点名称">
        <el-input v-model="queryForm.locName" placeholder="模糊搜索名称" clearable />
      </el-form-item>
      <el-form-item label="区域">
        <el-select v-model="queryForm.zoneType" placeholder="全部分类" clearable style="width: 140px">
          <el-option label="校区" value="校区" />
          <el-option label="地铁站" value="地铁站" />
          <el-option label="机场高铁" value="机场高铁" />
          <el-option label="商圈" value="商圈" />
        </el-select>
      </el-form-item>
      <el-form-item label="状态">
        <el-select v-model="queryForm.isActive" placeholder="全部" clearable style="width: 120px">
          <el-option label="启用" value="1" />
          <el-option label="停用" value="0" />
        </el-select>
      </el-form-item>
    </KQueryForm>
    <KQueryTable>
      <KTableBar title="高频集散点字典" :columns="columns" @refresh="fetchData">
        <template #buttons>
          <el-button
            v-access="'cpLocation:add'"
            type="primary"
            :icon="useRenderIcon('Plus')"
            @click="() => handleEdit({ title: '新增集散点', effect: fetchData })"
          >
            新增集散点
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
            <template #zoneType="{ row }">
              <el-tag
                :type="
                  row.zoneType === '机场高铁' || row.zoneType === '地铁站'
                    ? 'primary'
                    : row.zoneType === '校区'
                      ? 'success'
                      : 'warning'
                "
                effect="plain"
              >
                {{ row.zoneType }}
              </el-tag>
            </template>
            <template #isActive="{ row }">
              <el-tag :type="row.isActive === '1' ? 'success' : 'info'">
                {{ row.isActive === "1" ? "启用" : "停用" }}
              </el-tag>
            </template>
            <template #operation="{ row }">
              <el-button
                v-access="'cpLocation:detail'"
                class="!m-0"
                link
                type="info"
                :size="size"
                :icon="useRenderIcon('View')"
                @click="() => handleView({ id: row.id, title: '查看集散点', row })"
              >
                详情
              </el-button>
              <el-button
                v-access="'cpLocation:edit'"
                class="!m-0"
                link
                type="primary"
                :size="size"
                :icon="useRenderIcon('EditPen')"
                @click="
                  () =>
                    handleEdit({ id: row.id, title: '编辑集散点', row, effect: fetchData })
                "
              >
                编辑
              </el-button>
              <el-button
                v-access="'cpLocation:del'"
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

defineOptions({ name: "CpLocation", handleEdit, handleView });

defineRouteMeta({
  title: "高频集散点维护",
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
    locCode: "",
    locName: "",
    zoneType: "",
    isActive: "",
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
  hasPermission: () => access.hasAccess("cpLocation:detail"),
});

access.hasAccess("cpLocation:detail") && fetchData();

const columns = [
  { label: "序号", type: "index", width: 60, showOverflowTooltip: false },
  { label: "地点编码", prop: "locCode", align: "center", width: 150 },
  { label: "地点名称", prop: "locName", align: "center", minWidth: 200 },
  { label: "区域分类", prop: "zoneType", slot: "zoneType", align: "center", width: 120 },
  { label: "状态", prop: "isActive", slot: "isActive", align: "center", width: 100 },
  { label: "维护时间", prop: "createdAt", align: "center", width: 160 },
  { label: "操作", width: 210, align: "center", fixed: "right", slot: "operation", showOverflowTooltip: false },
];
</script>
