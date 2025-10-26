import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/admin/ambulancedata.dart';
import 'package:red_crescent/data/model/admin/ambulancemodel.dart';

class AmbulanceController extends GetxController {
  AmbulanceData ambulanceData = AmbulanceData(Get.find());
  List<AmbulanceModel> ambulances = [];
  Statusrequest statusRequest = Statusrequest.none;

  getAmbulances() async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await ambulanceData.getAll();
    statusRequest = handlingData(response);

    if (statusRequest == Statusrequest.success) {
      ambulances = (response['data'] as List)
          .map((e) => AmbulanceModel.fromJson(e))
          .toList();
    }
    update();
  }

  addAmbulance(String name, String phone, String location) async {
     statusRequest = Statusrequest.loading;
    update();
    await ambulanceData.add(name, phone, location);
    await getAmbulances();
     statusRequest = Statusrequest.success;
    update();
  }

  updateAmbulance(int id, String name, String phone, String location) async {
     statusRequest = Statusrequest.loading;
    update();
    await ambulanceData.update(id, name, phone, location);
    getAmbulances();
     statusRequest = Statusrequest.success;
    update();
  }

  deleteAmbulance(int id) async {
     statusRequest = Statusrequest.loading;
    update();
    await ambulanceData.delete(id);
  await  getAmbulances();
     statusRequest = Statusrequest.success;
    update();
  }

  @override
  void onInit() {
    getAmbulances();
    super.onInit();
  }
}
