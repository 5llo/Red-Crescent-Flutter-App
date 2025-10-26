import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/user/recievingpointdata.dart';

import 'package:red_crescent/data/model/user/recievingpointmodel.dart';

class ReceivingPointController extends GetxController {
  ReceivingPointData receivingPointData = ReceivingPointData(Get.find());
  List<ReceivingPointModel> points = [];
  Statusrequest statusRequest = Statusrequest.normal;

  @override
  void onInit() {
    getReceivingPoints();
    super.onInit();
  }

  void getReceivingPoints() async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await receivingPointData.getData();
    statusRequest = handlingData(response);

    if (statusRequest == Statusrequest.success) {
      List data = response['data'];
      points = data.map((e) => ReceivingPointModel.fromJson(e)).toList();
    } else {
      points = [];
    }

    update();
  }
}
