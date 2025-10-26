import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class MedicalPointData {
  final Crud crud;
  MedicalPointData(this.crud);

  // Get all medical points
  getAll() async {
    var response = await crud.getData(AppLink.medicalPoints);
    return response.fold((l) => l, (r) => r);
  }

  // Create new medical point
  create(Map data) async {
    var response = await crud.postData(AppLink.createMedicalPoint, data);
    return response.fold((l) => l, (r) => r);
  }

  // Update medical point (still post but with ID)
  update(int id, Map data) async {
    var response = await crud.postData("${AppLink.updateMedicalPoint}/$id", data);
    return response.fold((l) => l, (r) => r);
  }

  // Delete medical point (still post with ID)
  delete(int id) async {
    var response = await crud.postData("${AppLink.deleteMedicalPoint}/$id", {});
    return response.fold((l) => l, (r) => r);
  }
}
