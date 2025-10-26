import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/core/function/handlingdata.dart';
import 'package:red_crescent/data/datasource/remote/admin/volunteer_data.dart';
import 'package:red_crescent/data/model/admin/volunteer_model.dart';

class VolunteerController extends GetxController {
  VolunteerData volunteerData = VolunteerData(Get.find());
  List<VolunteerModel> volunteers = [];
  Statusrequest statusRequest = Statusrequest.none;

  getVolunteers() async {
    statusRequest = Statusrequest.loading;
    update();
    var response = await volunteerData.getAllVolunteers();
   
      List listData = response['data'];
      volunteers = listData.map((e) => VolunteerModel.fromJson(e)).toList();
    statusRequest = Statusrequest.success;
    update();

  }

  updateVolunteer(int id, Map<String, dynamic> data) async {
     statusRequest = Statusrequest.loading;
    update();

    var response = await volunteerData.updateVolunteer(id, data);
  
     await getVolunteers();
      statusRequest = Statusrequest.success;
    update();

    
  }

  deleteVolunteer(int id) async {
     statusRequest = Statusrequest.loading;
    update();

    var response = await volunteerData.deleteVolunteer(id);
  
      volunteers.removeWhere((v) => v.id == id);
 
     statusRequest = Statusrequest.success;
    update();

  }

  @override
  void onInit() {
    getVolunteers();
    super.onInit();
  }
}
