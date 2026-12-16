<template>
  <KDialogForm :read-pretty="readPretty">
    <el-form ref="formRef" :model="form" :rules="rules" label-width="100px">
      <KPage min-height="100" mode="transparent" :no-padding="true">
        <KSection :no-padding="true">
          <KBlock :no-padding="true">
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="学号" prop="studentNo">
                  <el-input
                    v-model="form.studentNo"
                    placeholder="如 2451007"
                    :disabled="Boolean(form.id)"
                    clearable
                  />
                </el-form-item>
              </KCol>
              <KCol :span="12">
                <el-form-item label="姓名" prop="studentName">
                  <el-input v-model="form.studentName" placeholder="请输入姓名" clearable />
                </el-form-item>
              </KCol>
            </KRow>
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="联系电话" prop="phone">
                  <el-input v-model="form.phone" placeholder="11 位手机号" clearable />
                </el-form-item>
              </KCol>
              <KCol :span="12">
                <el-form-item label="所在学院" prop="college">
                  <el-input v-model="form.college" placeholder="如 计算机与信息学院" clearable />
                </el-form-item>
              </KCol>
            </KRow>
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="信用分" prop="creditScore">
                  <el-input-number
                    v-model="form.creditScore"
                    :min="0"
                    :max="100"
                    style="width: 100%"
                  />
                </el-form-item>
              </KCol>
              <KCol :span="12">
                <el-form-item label="账户状态" prop="accountStatus">
                  <el-select v-model="form.accountStatus" placeholder="请选择" style="width: 100%">
                    <el-option label="正常 (NORMAL)" value="NORMAL" />
                    <el-option label="受限 (RESTRICTED)" value="RESTRICTED" />
                  </el-select>
                </el-form-item>
              </KCol>
            </KRow>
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
  studentNo: [
    { required: true, message: "请输入学号", trigger: "blur" },
    { min: 4, max: 20, message: "学号长度需在 4~20 位", trigger: "blur" },
  ],
  studentName: [{ required: true, message: "请输入姓名", trigger: "blur" }],
  phone: [
    { required: true, message: "请输入联系电话", trigger: "blur" },
    { pattern: /^1\d{10}$/, message: "请输入正确的 11 位手机号", trigger: "blur" },
  ],
  creditScore: [
    { required: true, message: "请输入信用分", trigger: "change" },
    { type: "number", min: 0, max: 100, message: "信用分范围 0~100", trigger: "change" },
  ],
};

const { form, reset, submit, closeDialog } = useDialogForm({
  id: toRef(props, "id"),
  formRef,
  default: {
    studentNo: "",
    studentName: "",
    phone: "",
    college: "",
    creditScore: 100,
    accountStatus: "NORMAL",
    moduleCode: "base",
    deptId: "0",
    ...props.row,
  },
  fetchById: (id) => detailApi({ id }),
  save: (model) => {
    const payload = {
      ...model,
      accountStatus: Number(model.creditScore) < 60 ? "RESTRICTED" : model.accountStatus,
    };
    if (payload.id) return updateApi(payload);
    return addApi(payload);
  },
});

defineExpose({ submit, reset, closeDialog });
</script>
