// ignore_for_file: avoid_renaming_method_parameters

import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/teacher/topstudentdata.dart';
// import 'package:red_crescent/data/model/studentsmodel.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/view/screen/user/ambulancepage.dart';
import 'package:red_crescent/view/screen/user/homepage.dart';
import 'package:red_crescent/view/screen/user/notifications.dart';
import 'package:red_crescent/view/screen/user/profilepage.dart';

abstract class Homescreenteachercontroller extends GetxController {
  changePage(int currentpage);
}

class HomescreenteachercontrollerImp extends Homescreenteachercontroller {
  int currentpage = 0;
  List<Widget> listPage = [
    const UserHomePage(),
     AmbulancePage(),
     NotificationsPage(),
    const ProfilePage(),
  ];

  List titlebutomapbarlist = [
    {"title": "الرئيسية", "icon": Icons.home_outlined},
    {"title": "إسعاف", "icon": Icons.emergency_outlined},
    {
      "title": "الاشعارات",
      "icon": Icons.notification_add_outlined,
    },
    {
      "title": "ملفي",
      "icon": Icons.person_2_outlined,
    },
  ];

  @override
  changePage(int i) {
    currentpage = i;
    update();
  }

  Topstudentdata topstudentdata = Topstudentdata(Get.find());
  late Statusrequest statusrequest;
  // List<StudentModel> students = [];

  getData() async {
    statusrequest = Statusrequest.loading;
    update();

    var response = await topstudentdata.getdata();
    statusrequest = handlingData(response);

    if (statusrequest == Statusrequest.success) {
      if (response['data'] == null) {
        statusrequest = Statusrequest.none;
      } else {
        //   students.clear();

        // final data = response['data'];
        // students.addAll((data as List)
        //     .map((e) => StudentModel.fromJson(e))
        //     .cast<StudentModel>());
        // print("✅ Students loaded: ${students.length}");
      }
    }
    update();
  }

  @override
  void onInit() {
    // getData();
    super.onInit();
  }
}
