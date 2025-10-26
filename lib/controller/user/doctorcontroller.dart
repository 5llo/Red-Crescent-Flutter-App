import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/user/doctordata.dart';
import 'package:red_crescent/data/model/user/doctormodel.dart';

class DoctorController extends GetxController {
  DoctorData doctorData = DoctorData(Get.find());
  List<DoctorModel> doctors = [];
  Statusrequest statusRequest = Statusrequest.normal;

  @override
  void onInit() {
    getDoctors();
    super.onInit();
  }

  void getDoctors() async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await doctorData.getDoctors();
    statusRequest = handlingData(response);

    if (statusRequest == Statusrequest.success) {
      List data = response['data'];
      doctors = data.map((e) => DoctorModel.fromJson(e)).toList();
    } else {
      doctors = [];
    }

    update();
  }
}
