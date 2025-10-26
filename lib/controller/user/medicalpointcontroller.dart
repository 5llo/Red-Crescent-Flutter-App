import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/user/medicalpointsdata.dart';

import 'package:red_crescent/data/model/user/medicalpointmodel.dart';

class MedicalPointController extends GetxController {
  MedicalPointData medicalPointData = MedicalPointData(Get.find());
  List<MedicalPointModel> points = [];
  Statusrequest statusRequest = Statusrequest.normal;

  @override
  void onInit() {
    getPoints();
    super.onInit();
  }

  void getPoints() async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await medicalPointData.getData();
    statusRequest = handlingData(response);

    if (statusRequest == Statusrequest.success) {
      List data = response['data'];
      points = data.map((e) => MedicalPointModel.fromJson(e)).toList();
    } else {
      points = [];
    }

    update();
  }
}
