import 'package:get/get.dart';
import 'package:red_crescent/data/datasource/remote/user/ambulancedata.dart';
import 'package:red_crescent/data/model/user/ambulancemodel.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';

class AmbulanceController extends GetxController {
  AmbulanceData ambulanceData = AmbulanceData(Get.find());
  List<AmbulanceModel> ambulances = [];
  Statusrequest statusRequest = Statusrequest.normal;

  @override
  void onInit() {
    getAmbulances();
    super.onInit();
  }

  void getAmbulances() async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await ambulanceData.getData();
    statusRequest = handlingData(response);

    if (statusRequest == Statusrequest.success) {
      List data = response['data'];
      ambulances = data.map((e) => AmbulanceModel.fromJson(e)).toList();
    } else {
      ambulances = [];
    }
    update();
  }
}
