import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/admin/dontainadmindata.dart';
import 'package:red_crescent/data/model/admin/donationmodel.dart';

class DonationController extends GetxController {
  DonationData data = DonationData(Get.find());
  List<DonationModel> donations = [];
  Statusrequest statusRequest = Statusrequest.none;

  @override
  void onInit() {
    getDonations();
    super.onInit();
  }

  Future<void> getDonations() async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await data.getAllDonations();
    statusRequest = handlingData(response);

    if (statusRequest == Statusrequest.success) {
      List list = response['data'];
      donations = list.map((e) => DonationModel.fromJson(e)).toList();
    }

    update();
  }
}
