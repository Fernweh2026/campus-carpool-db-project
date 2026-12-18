<template>
  <KDialogForm :read-pretty="readPretty">
    <el-form ref="formRef" :model="form" :rules="rules" label-width="105px">
      <KPage min-height="100" mode="transparent" :no-padding="true">
        <KSection :no-padding="true">
          <KBlock :no-padding="true">
            <el-form-item label="关联车次" prop="tripCode">
              <k-picker
                v-model="form.tripCode"
                placeholder="请选择涉及车次"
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
                <el-form-item label="申诉人" prop="reporterNo">
                  <k-picker
                    v-model="form.reporterNo"
                    placeholder="请选择申诉人"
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
                <el-form-item label="被投诉人" prop="targetNo">
                  <k-picker
                    v-model="form.targetNo"
                    placeholder="请选择被投诉人"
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
            </KRow>
            <el-form-item label="违约原因" prop="reason">
              <el-input
                v-model="form.reason"
                type="textarea"
                :rows="3"
                placeholder="如：临发车前未告知爽约，导致其余同学人均车费增加"
              />
            </el-form-item>
            <el-form-item label="管理员备注" prop="adminNote" v-if="form.id">
              <el-input v-model="form.adminNote" type="textarea" :rows="2" placeholder="仲裁备注" />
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
// 管理员（非学号账号）新建演示申诉时的默认申诉人学号，可在表单中通过 k-picker 改选
const DEFAULT_DEMO_REPORTER_NO = "2451001";

const formRef = ref();

const validateTarget = (_rule, value, callback) => {
  if (!value) return callback(new Error("请选择被投诉人"));
  if (value === form.reporterNo) {
    return callback(new Error("申诉人与被投诉人不能为同一人"));
  }
  callback();
};

const rules = {
  tripCode: [{ required: true, message: "请选择关联车次", trigger: "change" }],
  reporterNo: [{ required: true, message: "请选择申诉人", trigger: "change" }],
  targetNo: [{ validator: validateTarget, trigger: "change" }],
  reason: [
    { required: true, message: "请填写违约原因", trigger: "blur" },
    { min: 4, message: "请至少填写 4 个字的具体说明", trigger: "blur" },
  ],
};

const { form, reset, submit, closeDialog } = useDialogForm({
  id: toRef(props, "id"),
  formRef,
  default: {
    disputeCode: "",
    tripCode: "",
    reporterNo: isStudentNo ? currentUserName : DEFAULT_DEMO_REPORTER_NO,
    targetNo: "",
    reason: "",
    disputeStatus: "PENDING",
    adminNote: "",
    moduleCode: "carpool",
    deptId: "0",
    ...props.row,
  },
  fetchById: (id) => detailApi({ id }),
  save: (model) => (model.id ? updateApi(model) : addApi(model)),
});

defineExpose({ submit, reset, closeDialog });
</script>
