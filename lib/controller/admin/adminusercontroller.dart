import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/admin/adminuserdata.dart';
import 'package:red_crescent/data/model/admin/user.dart';

class UserController extends GetxController {
  final UserData data = UserData(Get.find());

  List<UserModel> users = [];
  Statusrequest statusRequest = Statusrequest.none;

  @override
  void onInit() {
    getAllUsers();
    super.onInit();
  }

  // جلب جميع المستخدمين
  Future<void> getAllUsers() async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.getAllUsers();
    statusRequest = Statusrequest.success;
    update();

    
      List list = response['data'];
      users = list.map((e) => UserModel.fromJson(e)).toList();
    
    update();
  }

  // تحديث فئة مستخدم
  Future<void> updateUserCategory(int id, String category) async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await data.updateUserCategory(id, category);
    statusRequest = Statusrequest.success;
    update();
      await getAllUsers(); // تحديث قائمة المستخدمين بعد التغيير
      Get.snackbar(
        "تم التحديث",
        "تم تعديل فئة المستخدم بنجاح",
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
    
    update();
  }
}
