import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class ReservationData {
  final Crud crud;
  ReservationData(this.crud);

  Future getReservations(String type) async {
    var response = await crud.postData(AppLink.showreversation, {
      "rev_type": type
    });
    return response.fold((l) => l, (r) => r);
  }
}