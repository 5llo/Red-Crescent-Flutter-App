import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/data/datasource/remote/admin/doctordata.dart';
import 'package:red_crescent/data/model/admin/doctormodel.dart';

class DoctorController extends GetxController {
  DoctorData data = DoctorData(Get.find());

  List<DoctorModel> doctors = [];
  List<MedicalPointModel> medicalPoints = [];
  Statusrequest statusRequest = Statusrequest.none;

  @override
  void onInit() {
    getAllData();
    super.onInit();
  }

  Future<void> getAllData() async {
    statusRequest = Statusrequest.loading;
    update();

    var responseDoctors = await data.getAllDoctors();
    var responsePoints = await data.getAllMedicalPoints();

    if (responseDoctors['status'] == "success" &&
        responsePoints['status'] == "success") {
      doctors = (responseDoctors['data'] as List)
          .map((e) => DoctorModel.fromJson(e))
          .toList();

      medicalPoints = (responsePoints['data'] as List)
          .map((e) => MedicalPointModel.fromJson(e))
          .toList();

      statusRequest = Statusrequest.success;
    } else {
      statusRequest = Statusrequest.failure;
    }
    update();
  }

  Future<void> addDoctor(String name, String specialis, int medicalPointId) async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.createDoctor({
      "name": name,
      "specialis": specialis,
      "medical_point_id": medicalPointId,
    });
    if (response['status'] == "success") {
      await getAllData();
      Get.snackbar("تمت الإضافة", "تم إضافة الطبيب بنجاح",
          backgroundColor: Colors.green, colorText: Colors.white);
    }
    update();
  }

  Future<void> updateDoctor(int id, String name, String specialis, int medicalPointId) async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.updateDoctor(id, {
      "name": name,
      "specialis": specialis,
      "medical_point_id": medicalPointId,
    });
    if (response['status'] == "success") {
      await getAllData();
      Get.snackbar("تم التحديث", "تم تعديل الطبيب بنجاح",
          backgroundColor: Colors.blue, colorText: Colors.white);
    }
    update();
  }

  Future<void> deleteDoctor(int id) async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.deleteDoctor(id);
    if (response['status'] == "success") {
      await getAllData();
      Get.snackbar("تم الحذف", "تم حذف الطبيب بنجاح",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
    update();
  }
}
