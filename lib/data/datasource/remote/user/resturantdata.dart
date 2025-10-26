import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class RestaurantData {
  Crud crud;
  RestaurantData(this.crud);

  Future sendData(Map<String, dynamic> data) async {
    var response = await crud.postData(AppLink.reservation, data);
    return response.fold((l) => l, (r) => r);
  }
}
