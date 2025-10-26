import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class AmbulanceData {
  Crud crud;
  AmbulanceData(this.crud);

  getAll() async {
    var response = await crud.getData(AppLink.adminambulances);
    return response.fold((l) => l, (r) => r);
  }

  add(String name, String phone, String location) async {
    var response = await crud.postData(AppLink.adminaddAmbulance, {
      "name": name,
      "phone": phone,
      "location": location,
    });
    return response.fold((l) => l, (r) => r);
  }

  update(int id, String name, String phone, String location) async {
    var response = await crud.postData("${AppLink.adminupdateAmbulance}/$id", {
      "number": name,
      "phone": phone,
      "address": location,
    });
    return response.fold((l) => l, (r) => r);
  }

  delete(int id) async {
    var response = await crud.postData("${AppLink.admindeleteAmbulance}/$id", {});
    return response.fold((l) => l, (r) => r);
  }
}
