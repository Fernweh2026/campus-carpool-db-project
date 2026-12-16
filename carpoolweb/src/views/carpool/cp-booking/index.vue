<template>
  <KQueryList>
    <KQueryForm>
      <el-form-item label="车次编号">
        <el-input v-model="queryForm.tripCode" placeholder="模糊搜索车次" clearable />
      </el-form-item>
      <el-form-item label="乘车人学号">
        <el-input v-model="queryForm.passengerNo" placeholder="模糊搜索学号" clearable />
      </el-form-item>
      <el-form-item label="订单状态">
        <el-select v-model="queryForm.bookingStatus" placeholder="全部" clearable style="width: 140px">
          <el-option label="已占座" value="CONFIRMED" />
          <el-option label="已取消" value="CANCELLED" />
        </el-select>
      </el-form-item>
    </KQueryForm>
    <KQueryTable>
      <KTableBar title="占座订单" :columns="columns" @refresh="fetchData">
        <template #buttons>
          <el-button
            v-access="'cpBooking:add'"
            type="primary"
            :icon="useRenderIcon('Plus')"
            @click="() => handleEdit({ title: '新增占座订单', effect: fetchData })"
          >
            新增占座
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
              <span>{{ row.startLocName }} → {{ row.destLocName }}</span>
            </template>
            <template #bookingStatus="{ row }">
              <el-tag :type="row.bookingStatus === 'CONFIRMED' ? 'success' : 'info'">
                {{ row.bookingStatus === "CONFIRMED" ? "已占座" : "已取消" }}
              </el-tag>
            </template>
            <template #operation="{ row }">
              <el-button
                v-if="row.bookingStatus === 'CONFIRMED'"
                v-access="'cpBooking:edit'"
                class="!m-0"
                link
                type="warning"
                :size="size"
                :icon="useRenderIcon('CloseBold')"
                @click="() => handleCancelBooking(row, fetchData)"
              >
                取消占座
              </el-button>
              <el-button
                v-access="'cpBooking:detail'"
                class="!m-0"
                link
                type="info"
                :size="size"
                :icon="useRenderIcon('View')"
                @click="() => handleView({ id: row.id, title: '订单详情', row })"
              >
                详情
              </el-button>
              <el-button
                v-access="'cpBooking:del'"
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
import { handleEdit, handleView, handleDelete, handleCancelBooking } from "./utils/hook";
import { pageApi } from "./utils/api";

defineOptions({ name: "CpBooking", handleEdit, handleView });

defineRouteMeta({
  title: "占座订单",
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
    tripCode: "",
    passengerNo: "",
    bookingStatus: "",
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
  hasPermission: () => access.hasAccess("cpBooking:detail"),
});

access.hasAccess("cpBooking:detail") && fetchData();

const columns = [
  { label: "订单编号", prop: "bookingCode", align: "center", width: 150 },
  { label: "车次编号", prop: "tripCode", align: "center", width: 135 },
  { label: "行程路线", slot: "route", align: "left", minWidth: 210 },
  { label: "乘车人", prop: "passengerName", align: "center", width: 100 },
  { label: "学号", prop: "passengerNo", align: "center", width: 110 },
  { label: "座位数", prop: "seatCount", align: "center", width: 80 },
  { label: "出发时间", prop: "departTime", align: "center", width: 145 },
  { label: "状态", prop: "bookingStatus", slot: "bookingStatus", align: "center", width: 100 },
  { label: "占座时间", prop: "joinedAt", align: "center", width: 145 },
  { label: "操作", width: 220, align: "center", fixed: "right", slot: "operation", showOverflowTooltip: false },
];
</script>
