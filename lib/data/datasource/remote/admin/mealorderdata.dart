import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class MealOrderData {
  final Crud crud;
  MealOrderData(this.crud);

  Future getOrders() async {
    var response = await crud.getData(AppLink.showmealorder);
    return response.fold((l) => l, (r) => r);
  }
}
