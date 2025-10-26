import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/admin/sceduledataadmin.dart';
import 'package:red_crescent/data/model/admin/sceduleadminmodel.dart';

class ReceivingScheduleController extends GetxController {
  final ReceivingScheduleData scheduleData;
  ReceivingScheduleController(this.scheduleData);

  Statusrequest statusRequest = Statusrequest.none;
  List<ReceivingSchedule> schedules = [];
  List<ReceivingPoint> points = [];

  @override
  void onInit() {
    getSchedules();
    super.onInit();
  }

  Future<void> getSchedules() async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await scheduleData.getSchedules();
    statusRequest = handlingData(response);

    if (statusRequest == Statusrequest.success) {
      if (response['status'] == "success") {
        schedules = (response['data'] as List)
            .map((e) => ReceivingSchedule.fromJson(e))
            .toList();
        points = (response['points'] as List)
            .map((e) => ReceivingPoint.fromJson(e))
            .toList();
      } else {
        statusRequest = Statusrequest.failure;
      }
    }
    update();
  }

 Future<void> updateSchedule(int userId, int? pointId, String? receivingTime) async {
  statusRequest = Statusrequest.loading;
  update();

  var response = await scheduleData.updateSchedule({
    "user_id": userId,
    "point_id": pointId,
    "receiving_time": receivingTime,
  });

  statusRequest = handlingData(response);

  if (statusRequest == Statusrequest.success) {
    if (response['status'] == "success") {
      // ✅ تحديث البيانات
      await getSchedules();

      // ✅ إظهار SnackBar
      Get.snackbar(
        "تم التحديث",
        "تم تحديث بيانات المستخدم بنجاح",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        borderRadius: 12,
      );
    } else {
      Get.snackbar(
        "خطأ",
        "فشل التحديث، حاول مرة أخرى",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        borderRadius: 12,
      );
    }
  }
  update();
}

}
