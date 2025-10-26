import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/user/dontaindata.dart';
import 'package:red_crescent/data/model/user/donation_model.dart';

class DonationController extends GetxController {
  DonationData donationData = DonationData(Get.find());
  List<DonationModel> donations = [];
  Statusrequest statusRequest = Statusrequest.normal;

  @override
  void onInit() {
    getDonations();
    super.onInit();
  }

  void getDonations() async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await donationData.getDonations();
    statusRequest = handlingData(response);

    if (statusRequest == Statusrequest.success) {
      List data = response['data'];
      donations = data.map((e) => DonationModel.fromJson(e)).toList();
    } else {
      donations = [];
    }

    update();
  }

  Future<bool> createOrUpdateDonation(DonationModel donation) async {
      statusRequest = Statusrequest.loading;
    update();
    var response = await donationData.postDonation(donation.toJson(), id: donation.id?.toString());
    var resultStatus = response['status'] == 'success';
    if (resultStatus) {
      getDonations();
    }
     update();
    return resultStatus;
  }

  Future<bool> deleteDonation(int id) async {
      statusRequest = Statusrequest.loading;
    update();
    var response = await donationData.deleteDonation(id.toString());
    var resultStatus = response['status'] == 'success';
    if (resultStatus) {
      getDonations();
    }
     update();
    return resultStatus;
  }
}
