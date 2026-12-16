import { ElMessage, ElMessageBox } from "element-plus";
import { ref } from "vue";
import { deleteApi, runCloseExpiredApi } from "./api";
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
    width: "52%",
    footerButtons: [
      {
        label: "重置",
        type: "info",
        btnClick: () => editRef.value.reset(),
      },
      {
        label: "提交行程",
        type: "primary",
        btnClick: async () => {
          await editRef.value.submit();
          ElMessage.success("保存成功");
          closeDialog(dialog);
        },
      },
    ],
    contentRenderer: () => <FormComponent ref={editRef} />,
  });
}

export async function handleDelete(ids, effect) {
  const callback = await ElMessageBox.confirm("确认删除所选行程？（关联订单/申诉可能被外键保护拦截）", "删除确认", {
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
    width: "52%",
    contentRenderer: () => <FormComponent ref={viewRef} readPretty />,
  });
}

export async function handleCloseExpired(effect) {
  const callback = await ElMessageBox.confirm(
    "将调用存储过程 sp_close_expired_trips 批量把已过出发时间的 OPEN/FULL 车次归档为 EXPIRED，是否继续？",
    "一键清理过期车次",
    { showCancelButton: true, type: "warning" }
  );
  if (callback !== "confirm") return;
  const res = await runCloseExpiredApi();
  if (res?.status === "Success") {
    ElMessage.success(res.message || `已清理 ${res.closedCount ?? 0} 条过期车次`);
    effect?.();
  } else {
    ElMessage.error(res?.message || "清理失败");
  }
}
