import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/admin/medical_point_data.dart';
import 'package:red_crescent/data/model/admin/medical_point_model.dart';

class MedicalPointController extends GetxController {
  
  
 MedicalPointData data = MedicalPointData(Get.find());


  List<MedicalPointModel> medicalPoints = [];
  Statusrequest statusRequest = Statusrequest.none;

  @override
  void onInit() {
    getMedicalPoints();
    super.onInit();
  }

  Future<void> getMedicalPoints() async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.getAll();
    statusRequest = handlingData(response);
    if (statusRequest == Statusrequest.success) {
      List list = response['data'];
      medicalPoints = list.map((e) => MedicalPointModel.fromJson(e)).toList();
    }
    update();
  }

  Future<void> addMedicalPoint(String name, String address) async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.create({"name": name, "address": address});
    if (response['status'] == "success") {
    await  getMedicalPoints();
    statusRequest = Statusrequest.success;
      Get.snackbar("تمت الإضافة", "تمت إضافة النقطة الطبية بنجاح",
          backgroundColor: Colors.green, colorText: Colors.white);
    }
    update();
  }

  Future<void> updateMedicalPoint(int id, String name, String address) async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.update(id, {"name": name, "address": address});
    if (response['status'] == "success") {
    await  getMedicalPoints();

          statusRequest = Statusrequest.success;

      Get.snackbar("تم التحديث", "تم تعديل النقطة الطبية بنجاح",
          backgroundColor: Colors.blue, colorText: Colors.white);
    }
    update();
  }

  Future<void> deleteMedicalPoint(int id) async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.delete(id);
    if (response['status'] == "success") {
     await  getMedicalPoints();

          statusRequest = Statusrequest.success;
          Get.closeAllSnackbars();
      Get.snackbar("تم الحذف", "تم حذف النقطة الطبية بنجاح",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
    update();
  }
}
