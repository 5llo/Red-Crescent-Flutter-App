import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/data/datasource/remote/user/volunteer_data.dart';
import 'package:red_crescent/data/model/user/volunteer_model.dart';

class VolunteerController extends GetxController {
  VolunteerData data = VolunteerData();

  List<VolunteerModel> volunteers = [];
  late Statusrequest statusRequest;

  @override
  void onInit() {
    super.onInit();
    getVolunteers();
  }

  Future<void> getVolunteers() async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await data.getVolunteers();
    if (response is Map && response['status'] == 'success') {
      statusRequest = Statusrequest.success;
      volunteers = (response['data'] as List)
          .map((e) => VolunteerModel.fromJson(e))
          .toList();
    } else {
      statusRequest = Statusrequest.failure;
    }

    update();
  }

  Future<bool> createOrUpdateVolunteer(VolunteerModel volunteer) async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await data.postVolunteer(
      volunteer.toJson(),
      id: volunteer.id?.toString(),
    );

    if (response is Map && response['status'] == 'success') {
      if (volunteer.id == null) {
        volunteers.add(VolunteerModel.fromJson(response['data']));
      } else {
        int index = volunteers.indexWhere((e) => e.id == volunteer.id);
        if (index != -1) {
          volunteers[index] = VolunteerModel.fromJson(response['data']);
        }
      }

      statusRequest = Statusrequest.success;
      update();
      return true;
    } else {
      statusRequest = Statusrequest.failure;
      update();
      return false;
    }
  }

  Future<bool> deleteVolunteer(String id) async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await data.deleteVolunteer(id);

    if (response is Map && response['status'] == 'success') {
      volunteers.removeWhere((element) => element.id.toString() == id);
      statusRequest = Statusrequest.success;
      update();
      return true;
    } else {
      statusRequest = Statusrequest.failure;
      update();
      return false;
    }
  }
}
