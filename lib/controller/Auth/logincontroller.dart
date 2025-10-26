// ignore_for_file: avoid_print

import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/constant/routes.dart';
import 'package:red_crescent/core/services/services.dart';
import 'package:red_crescent/data/datasource/remote/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class Logincontroller extends GetxController{
  login();
  toPageSignUp();
}

class LogincontrollerImp extends Logincontroller{

 final GlobalKey<FormState> formstate=GlobalKey<FormState>();


late TextEditingController email;
late TextEditingController password;
 int type =0;


 
 
MyServices myServices = Get.find();
   Statusrequest ? statusrequest=Statusrequest.none;

     LoginData loginData = LoginData(Get.find());

  List data = [];

@override


login() async {
  var formData = formstate.currentState;
  if (!formData!.validate()) return;

  statusrequest = Statusrequest.loading;
  update();

  try {
    // استدعاء API
    var response = await loginData.postdata(email.text, password.text);
    print("🚀 Response received: $response");

    if (response is Map) {
      if (response['status'] == 'failure' || response['status'] == 'error') {
        // فشل تسجيل الدخول
        Get.defaultDialog(
          title: "Warning",
          middleText: response['message'] ?? 'حدث خطأ',
          barrierDismissible: true,
          onWillPop: () async {
            statusrequest = Statusrequest.none;
            update();
            Get.offAllNamed(AppRoute.login);
            return true;
          },
        );
      } else if (response['status'] == 'success') {
        // ✅ نجاح تسجيل الدخول
        var userData = response['data'] ?? {};

        // حفظ البيانات في SharedPreferences
        final prefs = myServices.sharedPreferences;

        prefs.setInt("id", userData['id'] ?? 0);
        prefs.setString("name", userData['full_name'] ?? '');
        prefs.setString("email", userData['email'] ?? '');
        prefs.setString("balance", userData['balance']?.toString() ?? '0');
        prefs.setString("type", userData['role'] ?? 'user');
        prefs.setString("step", "2");
        prefs.setString("token", response['token'] ?? '');

        print("✅ Stored user data and token");

        // التوجيه حسب الدور
        if (userData['role'] == "user") {
          Get.offAllNamed(AppRoute.userhomepage);
        } else if (userData['role'] == "admin") {
          Get.offAllNamed(AppRoute.adminhomepage);
        }

        statusrequest = Statusrequest.success;
      }
    } else {
      // الرد غير متوقع
      Get.defaultDialog(
        title: "عذرا...",
        middleText: "اسم المستخدم او كلمة المرور غير صحيحة.",
        barrierDismissible: true,
        onWillPop: () async {
          statusrequest = Statusrequest.none;
          update();
          Get.offAllNamed(AppRoute.login);
          return true;
        },
      );
    }
  } catch (e) {
    print("❌ Error: $e");
    Get.defaultDialog(
      title: "عذرا...",
      middleText: "حدث خطأ أثناء الاتصال بالخادم.",
      barrierDismissible: true,
      onWillPop: () async {
        statusrequest = Statusrequest.none;
        update();
        return true;
      },
    );
  }

  update();
}


  @override
  toPageSignUp() {
    Get.offNamed(AppRoute.signUp);
    
}

  @override
  void onInit() {


    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {

    email.dispose();
    password.dispose();
    super.dispose();
  }
  
}