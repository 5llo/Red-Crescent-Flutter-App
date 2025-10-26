import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class VolunteerData {
  final Crud crud;
  VolunteerData(this.crud);

  getAllVolunteers() async {
    var response = await crud.getData(AppLink.volunteers);
    return response.fold((l) => l, (r) => r);
  }

  // Update volunteer
  updateVolunteer(int id, Map<String, dynamic> data) async {
    var response = await crud.postData("${AppLink.updateVolunteeradmin}/$id", data);
    return response.fold((l) => l, (r) => r);
  }

  // Delete volunteer using putData
  deleteVolunteer(int id) async {
    var response = await crud.postData("${AppLink.deleteVolunteeradmin}/$id", {"action": "delete"});
    return response.fold((l) => l, (r) => r);
  }
}
