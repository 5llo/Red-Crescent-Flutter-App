import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class ReceivingPointData {
  Crud crud;
  ReceivingPointData(this.crud);

  getData() async {
    var response = await crud.getData(AppLink.receivingPoints);
    return response.fold((l) => l, (r) => r);
  }
}
