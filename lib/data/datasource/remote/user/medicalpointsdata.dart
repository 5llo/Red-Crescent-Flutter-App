import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class MedicalPointData {
  Crud crud;
  MedicalPointData(this.crud);

  Future getData() async {
    var response = await crud.getData(AppLink.getpoints);
    return response.fold((l) => l, (r) => r);
  }
}
