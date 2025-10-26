import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class ReceivingPointsData {
  Crud crud;
  ReceivingPointsData(this.crud);

  getData() async {
    var response = await crud.getData(AppLink.receivingPointsforadmin);
    return response.fold((l) => l, (r) => r);
  }

  addData(Map<String, dynamic> data) async {
    var response = await crud.postData(AppLink.receivingPointsAdd, data);
    return response.fold((l) => l, (r) => r);
  }

  updateData(int id, Map<String, dynamic> data) async {
    var response = await crud.postData("${AppLink.receivingPointsUpdate}/$id", data);
    return response.fold((l) => l, (r) => r);
  }

  deleteData(int id) async {
    var response = await crud.postData("${AppLink.receivingPointsDelete}/$id", {});
    return response.fold((l) => l, (r) => r);
  }
}
