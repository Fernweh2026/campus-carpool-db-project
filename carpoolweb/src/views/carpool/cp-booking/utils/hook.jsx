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
    width: "46%",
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
          ElMessage.success("保存成功，余座已联动更新");
          closeDialog(dialog);
        },
      },
    ],
    contentRenderer: () => <FormComponent ref={editRef} />,
  });
}

export async function handleCancelBooking(row, effect) {
  const callback = await ElMessageBox.confirm(
    `确认取消订单 ${row.bookingCode}？数据库触发器将自动回滚该车次余座，并在满员时恢复拼单中 (OPEN)！`,
    "取消占座确认",
    { showCancelButton: true, type: "warning" }
  );
  if (callback !== "confirm") return;
  await updateApi({
    id: row.id,
    bookingCode: row.bookingCode,
    tripCode: row.tripCode,
    passengerNo: row.passengerNo,
    seatCount: row.seatCount,
    bookingStatus: "CANCELLED",
  });
  ElMessage.success("已取消占座，余座已自动释放");
  effect?.();
}

export async function handleDelete(ids, effect) {
  const callback = await ElMessageBox.confirm("确认删除所选占座订单？", "删除确认", {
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
    width: "46%",
    contentRenderer: () => <FormComponent ref={viewRef} readPretty />,
  });
}
