import { ElMessage, ElMessageBox } from "element-plus";
import { ref } from "vue";
import { deleteApi, updateApi } from "./api";
import {
  addDialog,
  closeDialog,
} from "@@/plugin-platform/components/dialog/hook";
import FormComponent from "../form.vue";

export function handleEdit(editOptions) {
  const editRef = ref();
  const dialog = addDialog({
    effect: editOptions.effect,
    title: editOptions.title,
    props: editOptions,
    width: "48%",
    footerButtons: [
      {
        label: "重置",
        type: "info",
        btnClick: () => editRef.value.reset(),
      },
      {
        label: "提交申诉",
        type: "primary",
        btnClick: async () => {
          await editRef.value.submit();
          ElMessage.success("提交成功");
          closeDialog(dialog);
        },
      },
    ],
    contentRenderer: () => <FormComponent ref={editRef} />,
  });
}

export async function handleArbitrate(row, decision, effect) {
  const isApprove = decision === "APPROVED";
  const res = await ElMessageBox.prompt(
    isApprove
      ? `判定违约成立后，数据库触发器将自动扣减 ${row.targetName} (${row.targetNo}) 20 信用分，并自动写入信用流水！请输入仲裁说明：`
      : `将驳回申诉 ${row.disputeCode}（不扣分），请输入驳回说明：`,
    isApprove ? "仲裁：判定违约" : "仲裁：驳回申诉",
    {
      confirmButtonText: isApprove ? "确认扣分" : "确认驳回",
      cancelButtonText: "取消",
      inputPlaceholder: isApprove ? "核实爽约/失联属实" : "证据不足，予以驳回",
      inputValue: isApprove ? "核实违约属实，按规则扣减20信用分" : "情况核实无误，驳回申诉",
      type: isApprove ? "warning" : "info",
    }
  );
  await updateApi({
    id: row.id,
    disputeCode: row.disputeCode,
    tripCode: row.tripCode,
    reporterNo: row.reporterNo,
    targetNo: row.targetNo,
    reason: row.reason,
    disputeStatus: decision,
    adminNote: res.value || "",
  });
  ElMessage.success(isApprove ? "已判定违约，已联动扣减 20 分并记录信用流水" : "已驳回该申诉");
  effect?.();
}

export async function handleDelete(ids, effect) {
  const callback = await ElMessageBox.confirm("确认删除所选申诉记录？", "删除确认", {
    showCancelButton: true,
    type: "warning",
  });
  if (callback !== "confirm") return;
  const deleteId = Array.isArray(ids) ? ids.join(",") : ids;
  await deleteApi({ ids: deleteId });
  ElMessage.success("删除成功");
  effect?.();
}

export function handleView(editOptions) {
  const viewRef = ref();
  addDialog({
    title: editOptions.title,
    props: editOptions,
    width: "48%",
    contentRenderer: () => <FormComponent ref={viewRef} readPretty />,
  });
}
