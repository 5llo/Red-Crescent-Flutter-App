import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class AmbulanceData {
  Crud crud;
  AmbulanceData(this.crud);

  getData() async {
    var response = await crud.getData(AppLink.ambulances);
    return response.fold((l) => l, (r) => r);
  }
}
