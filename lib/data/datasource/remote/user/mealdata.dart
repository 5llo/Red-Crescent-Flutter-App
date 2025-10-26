import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class Mealdata {
  Crud crud;

  Mealdata(this.crud);

  senddata(
    String room,
    String order,
    String persons,
    String total,
  ) async {
    var response = await crud.postData(AppLink.reversemeal, {
        "room_number": room,
      "order_number": order,
      "number_of_person": persons,
      "amount": total,
    });
    return response.fold((l) => l, (r) => r);
  }
}
