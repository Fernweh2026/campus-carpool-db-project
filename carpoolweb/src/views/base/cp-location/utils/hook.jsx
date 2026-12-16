import { ElMessage, ElMessageBox } from "element-plus";
import { ref } from "vue";
import { deleteApi } from "./api";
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
    width: "42%",
    footerButtons: [
      {
        label: "重置",
        type: "info",
        btnClick: () => editRef.value.reset(),
      },
      {
        label: "保存",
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
  const callback = await ElMessageBox.confirm("确认删除所选集散点？（若已被行程引用将被外键保护拦截）", "删除确认", {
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
    width: "42%",
    contentRenderer: () => <FormComponent ref={viewRef} readPretty />,
  });
}
