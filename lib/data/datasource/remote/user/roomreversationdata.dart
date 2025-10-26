// lib/data/datasource/remote/user/roomreservationdata.dart
import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class RoomReservationData {
  Crud crud;

  RoomReservationData(this.crud);

  Future getReservations() async {
    var response = await crud.getData(AppLink.viewRoomReservations,); // أرسل body إذا كان مطلوب
    return response.fold((l) => l, (r) => r);
  }

}
