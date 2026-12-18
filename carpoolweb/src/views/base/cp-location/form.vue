<template>
  <KDialogForm :read-pretty="readPretty">
    <el-form ref="formRef" :model="form" :rules="rules" label-width="100px">
      <KPage min-height="100" mode="transparent" :no-padding="true">
        <KSection :no-padding="true">
          <KBlock :no-padding="true">
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="地点编码" prop="locCode">
                  <el-input
                    v-model="form.locCode"
                    placeholder="如 LOC_LIB_W"
                    :disabled="Boolean(form.id)"
                    clearable
                  />
                </el-form-item>
              </KCol>
              <KCol :span="12">
                <el-form-item label="区域分类" prop="zoneType">
                  <el-select v-model="form.zoneType" placeholder="请选择" style="width: 100%">
                    <el-option label="校区" value="校区" />
                    <el-option label="地铁站" value="地铁站" />
                    <el-option label="机场高铁" value="机场高铁" />
                    <el-option label="商圈" value="商圈" />
                  </el-select>
                </el-form-item>
              </KCol>
            </KRow>
            <el-form-item label="地点名称" prop="locName">
              <el-input v-model="form.locName" placeholder="如 图书馆西侧网约车点" clearable />
            </el-form-item>
            <el-form-item label="启用状态" prop="isActive">
              <el-radio-group v-model="form.isActive">
                <el-radio value="1">启用</el-radio>
                <el-radio value="0">停用</el-radio>
              </el-radio-group>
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
  locCode: [
    { required: true, message: "请输入地点编码", trigger: "blur" },
    { pattern: /^[A-Z0-9_]+$/, message: "建议仅使用大写字母、数字和下划线", trigger: "blur" },
  ],
  locName: [{ required: true, message: "请输入地点名称", trigger: "blur" }],
  zoneType: [{ required: true, message: "请选择区域分类", trigger: "change" }],
};

const { form, reset, submit, closeDialog } = useDialogForm({
  id: toRef(props, "id"),
  formRef,
  default: {
    locCode: "",
    locName: "",
    zoneType: "校区",
    isActive: "1",
    moduleCode: "base",
    deptId: "0",
    ...props.row,
  },
  fetchById: (id) => detailApi({ id }),
  save: (model) => (model.id ? updateApi(model) : addApi(model)),
});

defineExpose({ submit, reset, closeDialog });
</script>
