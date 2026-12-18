<template>
  <KDialogForm :read-pretty="readPretty">
    <el-form ref="formRef" :model="form" :rules="rules" label-width="105px">
      <KPage min-height="100" mode="transparent" :no-padding="true">
        <KSection :no-padding="true">
          <KBlock :no-padding="true">
            <el-form-item label="选择车次" prop="tripCode">
              <k-picker
                v-model="form.tripCode"
                placeholder="请选择要加入的车次"
                style="width: 100%"
                :request-option="{
                  url: '/carpool/cpTrip/list',
                  method: 'get',
                  appPrefix: true,
                  label: 'tripLabel',
                  value: 'tripCode',
                  params: [],
                }"
              />
            </el-form-item>
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="乘车人" prop="passengerNo">
                  <k-picker
                    v-model="form.passengerNo"
                    placeholder="请选择乘车人学号"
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
              </KCol>
              <KCol :span="12">
                <el-form-item label="占座数量" prop="seatCount">
                  <el-input-number v-model="form.seatCount" :min="1" :max="6" style="width: 100%" />
                </el-form-item>
              </KCol>
            </KRow>
            <el-form-item label="订单状态" prop="bookingStatus" v-if="form.id">
              <el-select v-model="form.bookingStatus" style="width: 220px">
                <el-option label="已占座 (CONFIRMED)" value="CONFIRMED" />
                <el-option label="已取消 (CANCELLED)" value="CANCELLED" />
              </el-select>
            </el-form-item>
          </KBlock>
        </KSection>
      </KPage>
    </el-form>
  </KDialogForm>
</template>

<script setup>
import { ref, toRef } from "vue";
import { useDialogForm } from "@@/plugin-platform/utils/hooks";
import { useUserInfo } from "@@/plugin-login/store/index.js";
import { addApi, updateApi, detailApi } from "./utils/api";

defineOptions({ inheritAttrs: false });

const props = defineProps({
  id: { type: String },
  row: { type: Object, default: () => ({}) },
  readPretty: { type: Boolean },
});

const userInfo = useUserInfo();
const currentUserName = userInfo.value?.userName || userInfo.value?.username || "";
const isStudentNo = /^\d{4,}$/.test(currentUserName);
// 管理员（非学号账号）演示新增占座时的默认乘车人学号，可在表单中通过 k-picker 改选
const DEFAULT_DEMO_PASSENGER_NO = "2451003";

const formRef = ref();

const rules = {
  tripCode: [{ required: true, message: "请选择车次", trigger: "change" }],
  passengerNo: [{ required: true, message: "请选择乘车人", trigger: "change" }],
  seatCount: [
    { required: true, message: "请填写占座数量", trigger: "change" },
    { type: "number", min: 1, max: 6, message: "单次占座 1~6 座", trigger: "change" },
  ],
};

const { form, reset, submit, closeDialog } = useDialogForm({
  id: toRef(props, "id"),
  formRef,
  default: {
    bookingCode: "",
    tripCode: "",
    passengerNo: isStudentNo ? currentUserName : DEFAULT_DEMO_PASSENGER_NO,
    seatCount: 1,
    bookingStatus: "CONFIRMED",
    moduleCode: "carpool",
    deptId: "0",
    ...props.row,
  },
  fetchById: (id) => detailApi({ id }),
  save: (model) => (model.id ? updateApi(model) : addApi(model)),
});

defineExpose({ submit, reset, closeDialog });
</script>
