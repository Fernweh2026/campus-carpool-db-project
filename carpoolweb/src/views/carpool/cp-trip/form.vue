<template>
  <KDialogForm :read-pretty="readPretty">
    <el-form ref="formRef" :model="form" :rules="rules" label-width="110px">
      <KPage min-height="100" mode="transparent" :no-padding="true">
        <KSection :no-padding="true">
          <KBlock :no-padding="true">
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="车次编号" prop="tripCode">
                  <el-input
                    v-model="form.tripCode"
                    placeholder="留空由系统自动生成"
                    :disabled="Boolean(form.id)"
                    clearable
                  />
                </el-form-item>
              </KCol>
              <KCol :span="12">
                <el-form-item label="发起人" prop="creatorNo">
                  <k-picker
                    v-model="form.creatorNo"
                    placeholder="请选择发起人学号"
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
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="出发地" prop="startLocCode">
                  <k-picker
                    v-model="form.startLocCode"
                    placeholder="请选择出发集散点"
                    :request-option="{
                      url: '/base/cpLocation/list',
                      method: 'get',
                      appPrefix: true,
                      label: 'locName',
                      value: 'locCode',
                      params: [],
                    }"
                  />
                </el-form-item>
              </KCol>
              <KCol :span="12">
                <el-form-item label="目的地" prop="destLocCode">
                  <k-picker
                    v-model="form.destLocCode"
                    placeholder="请选择目的集散点"
                    :request-option="{
                      url: '/base/cpLocation/list',
                      method: 'get',
                      appPrefix: true,
                      label: 'locName',
                      value: 'locCode',
                      params: [],
                    }"
                  />
                </el-form-item>
              </KCol>
            </KRow>
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="出发时间" prop="departTime">
                  <el-date-picker
                    v-model="form.departTime"
                    type="datetime"
                    value-format="YYYY-MM-DD HH:mm:ss"
                    placeholder="选择出发时间"
                    style="width: 100%"
                  />
                </el-form-item>
              </KCol>
              <KCol :span="12">
                <el-form-item label="预估总价 (元)" prop="estTotalFee">
                  <el-input-number
                    v-model="form.estTotalFee"
                    :min="1"
                    :max="2000"
                    :precision="2"
                    :step="5"
                    style="width: 100%"
                  />
                </el-form-item>
              </KCol>
            </KRow>
            <KRow :gutter="16">
              <KCol :span="12">
                <el-form-item label="总座位数" prop="totalSeats">
                  <el-input-number
                    v-model="form.totalSeats"
                    :min="1"
                    :max="6"
                    style="width: 100%"
                    @change="onTotalSeatsChange"
                  />
                </el-form-item>
              </KCol>
              <KCol :span="12">
                <el-form-item label="当前余座" prop="remainSeats">
                  <el-input-number
                    v-model="form.remainSeats"
                    :min="0"
                    :max="form.totalSeats || 6"
                    style="width: 100%"
                  />
                </el-form-item>
              </KCol>
            </KRow>
            <KRow :gutter="16" v-if="form.id">
              <KCol :span="12">
                <el-form-item label="行程状态" prop="tripStatus">
                  <el-select v-model="form.tripStatus" style="width: 100%">
                    <el-option label="拼单中 (OPEN)" value="OPEN" />
                    <el-option label="已成团 (FULL)" value="FULL" />
                    <el-option label="已完成 (COMPLETED)" value="COMPLETED" />
                    <el-option label="已过期 (EXPIRED)" value="EXPIRED" />
                  </el-select>
                </el-form-item>
              </KCol>
            </KRow>
            <el-form-item label="行程备注" prop="remark">
              <el-input
                v-model="form.remark"
                type="textarea"
                :rows="3"
                placeholder="如：行李较多可先联系，准点发车不等人"
                clearable
              />
            </el-form-item>
          </KBlock>
        </KSection>
      </KPage>
    </el-form>
  </KDialogForm>
</template>

<script setup>
import { ref, toRef } from "vue";
import dayjs from "dayjs";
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
// 管理员（非学号账号）新建演示行程时的默认发起人学号，可在表单中通过 k-picker 改选
const DEFAULT_DEMO_CREATOR_NO = "2451001";

const formRef = ref();

const validateDest = (_rule, value, callback) => {
  if (!value) return callback(new Error("请选择目的地"));
  if (value === form.startLocCode) {
    return callback(new Error("目的地不能与出发地相同"));
  }
  callback();
};

const validateDepartTime = (_rule, value, callback) => {
  if (!value) return callback(new Error("请选择出发时间"));
  if (!form.id && dayjs(value).isBefore(dayjs().subtract(5, "minute"))) {
    return callback(new Error("新发布行程的出发时间不能早于当前时间"));
  }
  callback();
};

const rules = {
  creatorNo: [{ required: true, message: "请选择发起人", trigger: "change" }],
  startLocCode: [{ required: true, message: "请选择出发地", trigger: "change" }],
  destLocCode: [{ validator: validateDest, trigger: "change" }],
  departTime: [{ validator: validateDepartTime, trigger: "change" }],
  totalSeats: [
    { required: true, message: "请填写总座位数", trigger: "change" },
    { type: "number", min: 1, max: 6, message: "总座位数须在 1~6 之间", trigger: "change" },
  ],
  estTotalFee: [
    { required: true, message: "请填写预估总价", trigger: "change" },
    { type: "number", min: 0.01, message: "预估总价必须大于 0", trigger: "change" },
  ],
};

const { form, reset, submit, closeDialog } = useDialogForm({
  id: toRef(props, "id"),
  formRef,
  default: {
    tripCode: "",
    creatorNo: isStudentNo ? currentUserName : DEFAULT_DEMO_CREATOR_NO,
    startLocCode: "",
    destLocCode: "",
    departTime: dayjs().add(2, "hour").format("YYYY-MM-DD HH:mm:ss"),
    totalSeats: 4,
    remainSeats: 3,
    estTotalFee: 100,
    tripStatus: "OPEN",
    remark: "",
    moduleCode: "carpool",
    deptId: "0",
    ...props.row,
  },
  fetchById: (id) => detailApi({ id }),
  save: (model) => {
    const payload = {
      ...model,
      departTime: model.departTime ? dayjs(model.departTime).format("YYYY-MM-DD HH:mm:ss") : "",
    };
    if (payload.id) return updateApi(payload);
    return addApi(payload);
  },
});

const onTotalSeatsChange = (val) => {
  if (!form.id && typeof val === "number") {
    form.remainSeats = Math.max(val - 1, 0);
  }
};

defineExpose({ submit, reset, closeDialog });
</script>
