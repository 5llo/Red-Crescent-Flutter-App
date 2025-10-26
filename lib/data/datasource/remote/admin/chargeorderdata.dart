import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class ChargeOrderData {
  final Crud crud;
  ChargeOrderData(this.crud);

  Future<dynamic> getUnconfirmedOrders() async {
    var response = await crud.getData(AppLink.adminGetChargeOrders,); // POST or GET depends on your backend
    return response.fold((l) => l, (r) => r);
  }

  Future<dynamic> updateOrderStatus({
    required int orderId,
    required String status,
  }) async {
    var response = await crud.postData(AppLink.adminUpdateChargeOrder, {
      'id': orderId.toString(),
      'status': status,
    });
    return response.fold((l) => l, (r) => r);
  }
}
