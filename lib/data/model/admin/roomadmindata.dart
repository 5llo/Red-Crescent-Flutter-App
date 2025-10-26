import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class RoomAdminData {
  Crud crud;

  RoomAdminData(this.crud);

  Future getRooms() async {
    var response = await crud.getData(AppLink.storeandindex);
    return response.fold((l) => l, (r) => r);
  }

 
Future addRoom(Map<String, dynamic> roomData, List<String> imagePaths) async {
  var response = await crud.postDataWithImages(AppLink.storeandindex, roomData, imagePaths);
  return response.fold((l) => l, (r) => r);
}

Future updateRoom(Map<String, dynamic> roomData, List<String>? imagePaths) async {
  if (imagePaths != null && imagePaths.isNotEmpty) {
    var response = await crud.postDataWithImages(AppLink.updateroom, roomData, imagePaths);
    return response.fold((l) => l, (r) => r);
  } else {
    var response = await crud.postData(AppLink.updateroom, roomData);
    return response.fold((l) => l, (r) => r);
  }
}



}
