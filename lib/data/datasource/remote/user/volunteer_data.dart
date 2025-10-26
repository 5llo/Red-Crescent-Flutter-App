import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class VolunteerData {
  Crud crud = Crud();

  Future getVolunteers() async {
    var response = await crud.getData(AppLink.getAllVolunteers);
    return response.fold((l) => l, (r) => r);
  }

  Future postVolunteer(Map<String, dynamic> data, {String? id}) async {
    String url = id == null 
        ? AppLink.createVolunteer 
        : "${AppLink.updateVolunteer}/$id";
    var response = await crud.postData(url, data);
    return response.fold((l) => l, (r) => r);
  }

Future deleteVolunteer(String id) async {
  var response = await crud.postData("${AppLink.deleteVolunteer}/$id/delete", {});
  return response.fold((l) => l, (r) => r);
}

}
