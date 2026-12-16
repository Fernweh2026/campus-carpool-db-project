<template>
  <KDialogForm :read-pretty="readPretty">
    <el-form ref="formRef" :model="form" :rules="rules" label-width="105px">
      <KPage min-height="100" mode="transparent" :no-padding="true">
        <KSection :no-padding="true">
          <KBlock :no-padding="true">
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="学生" prop="studentNo">
                  <k-picker
                    v-model="form.studentNo"
                    placeholder="请选择学生"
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
                <el-form-item label="分值变动" prop="delta">
                  <el-input-number v-model="form.delta" :min="-100" :max="100" style="width: 100%" />
                </el-form-item>
              </KCol>
            </KRow>
            <el-form-item label="关联申诉单号" prop="disputeCode">
              <el-input v-model="form.disputeCode" placeholder="选填，如 DP2026121701" clearable />
            </el-form-item>
            <el-form-item label="变动原因" prop="reason">
              <el-input v-model="form.reason" type="textarea" :rows="3" placeholder="请输入信用分变动原因" />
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
import { addApi, updateApi, detailApi } from "./utils/api";

defineOptions({ inheritAttrs: false });

const props = defineProps({
  id: { type: String },
  row: { type: Object, default: () => ({}) },
  readPretty: { type: Boolean },
});

const formRef = ref();

const rules = {
  studentNo: [{ required: true, message: "请选择学生", trigger: "change" }],
  delta: [{ required: true, message: "请输入变动分值", trigger: "change" }],
  reason: [{ required: true, message: "请填写变动原因", trigger: "blur" }],
};

const { form, reset, submit, closeDialog } = useDialogForm({
  id: toRef(props, "id"),
  formRef,
  default: {
    logCode: "",
    studentNo: "",
    delta: -5,
    reason: "",
    disputeCode: "",
    moduleCode: "carpool",
    deptId: "0",
    ...props.row,
  },
  fetchById: (id) => detailApi({ id }),
  save: (model) => (model.id ? updateApi(model) : addApi(model)),
});

defineExpose({ submit, reset, closeDialog });
</script>
