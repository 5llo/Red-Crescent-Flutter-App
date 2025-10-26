import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class RoomData {
  Crud crud = Crud();

  // دالة لجلب الغرف (مثال)
getRoomsByType() async {
    var response = await crud.getData(AppLink.rooms);
    return response.fold((l) => l, (r) => r);
  }

  // دالة حجز الغرفة
   reserveRoom(Map<String, dynamic> data) async {
    var response = await crud.postData(AppLink.reserveroom, data);
    return response.fold((l) => l, (r) => r);
  }

}
