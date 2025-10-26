import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class DoctorData {
  final Crud crud;
  DoctorData(this.crud);

  getAllDoctors() async {
    var response = await crud.getData(AppLink.doctors);
    return response.fold((l) => l, (r) => r);
  }

  getAllMedicalPoints() async {
    var response = await crud.getData(AppLink.medicalPoints);
    return response.fold((l) => l, (r) => r);
  }

  createDoctor(Map data) async {
    var response = await crud.postData(AppLink.createDoctor, data);
    return response.fold((l) => l, (r) => r);
  }

  updateDoctor(int id, Map data) async {
    var response = await crud.postData("${AppLink.updateDoctor}/$id", data);
    return response.fold((l) => l, (r) => r);
  }

  deleteDoctor(int id) async {
    var response = await crud.postData("${AppLink.deleteDoctor}/$id", {});
    return response.fold((l) => l, (r) => r);
  }
}
