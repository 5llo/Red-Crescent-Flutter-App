// ignore_for_file: avoid_print


import 'package:red_crescent/core/constant/routes.dart';
import 'package:red_crescent/core/services/services.dart';
import 'package:red_crescent/data/datasource/remote/auth/signup.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/class/statusrequest.dart';

abstract class Signupcontorller extends GetxController {
  signup();
  toPageLogin();
}

class SignupcontorllerImp extends Signupcontorller {
final  GlobalKey<FormState> setstate = GlobalKey<FormState>();
  late TextEditingController email;
  late TextEditingController password;
  late TextEditingController fullname;
  late TextEditingController confirmed;

   Statusrequest ? statusrequest=Statusrequest.none;

  SignUpData signUpData = SignUpData(Get.find());


MyServices myServices = Get.find();


  List data = [];

  @override
  signup() async {
  var formData = setstate.currentState;
  if (!formData!.validate()) return;

  statusrequest = Statusrequest.loading;
  update();

  try {
    // استدعاء API
    var response = await signUpData.postdata(
      fullname.text, email.text, password.text, confirmed.text
    );
    print("🚀 Response received: $response");

    if (response is Map) {
      // فشل التسجيل أو Validation
      if (response['status'] == 'failure' || response['status'] == 'error') {
        String errorMessage = "Something went wrong. Try again.";

        if (response.containsKey('message')) {
          var message = response['message'];
          if (message is Map) {
            if (message.containsKey('email') && message['email'] is List && message['email'].isNotEmpty) {
              errorMessage = message['email'].first;
            } else if (message.containsKey('username') && message['username'] is List && message['username'].isNotEmpty) {
              errorMessage = message['username'].first;
            } else if (message.containsKey('password') && message['password'] is List && message['password'].isNotEmpty) {
              errorMessage = message['password'].first;
            }
          }
        }

        Get.defaultDialog(
          title: "Warning",
          middleText: errorMessage,
          barrierDismissible: true,
          onWillPop: () async {
            statusrequest = Statusrequest.none;
            update();
            Get.back();
            return true;
          },
        );
        return;
      }

      // نجاح التسجيل
      if (response['status'] == 'success') {
        var userData = response['data'] ?? {};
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
        return;
      }
    }

    // في حالة الرد غير متوقع
    Get.defaultDialog(
      title: "Error",
      middleText: "Something went wrong. Try again.",
      barrierDismissible: true,
      onWillPop: () async {
        statusrequest = Statusrequest.none;
        update();
        Get.offAllNamed(AppRoute.signUp);
        return true;
      },
    );
  } catch (e) {
    print("❌ Error: $e");
    Get.defaultDialog(
      title: "Error",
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
  toPageLogin() {
    Get.offNamed(AppRoute.login);
    
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();
    confirmed = TextEditingController();
    fullname = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    confirmed.dispose();
    fullname.dispose();
    super.dispose();
  }


///////this for google: 



 




}
