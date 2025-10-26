import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/user/recievingsceduledata.dart';
import 'package:red_crescent/data/model/user/recievingschdulemodel.dart';

class ReceivingScheduleController extends GetxController {
  ReceivingScheduleData receivingScheduleData = ReceivingScheduleData(Get.find());
  List<ReceivingScheduleModel> schedules = [];
  Statusrequest statusRequest = Statusrequest.normal;

  @override
  void onInit() {
    getSchedules();
    super.onInit();
  }

  void getSchedules() async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await receivingScheduleData.getData();
    statusRequest = handlingData(response);

    if (statusRequest == Statusrequest.success) {
      var data = response['data'];
      schedules = [ReceivingScheduleModel.fromJson(data)]; // single schedule as per API
    } else {
      schedules = [];
    }

    update();
  }
}
