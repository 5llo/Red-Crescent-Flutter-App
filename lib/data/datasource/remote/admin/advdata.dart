import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class AdvertisementData {
  Crud crud;
  AdvertisementData(this.crud);

  getData() async {
    var response = await crud.getData(AppLink.userhomepage);
    return response.fold((l) => l, (r) => r);
  }

  deleteData(int roomId) async {
    var response = await crud.postData(AppLink.admindeleteadv, {
      'id': roomId.toString(),
    });
    return response.fold((l) => l, (r) => r);
  }

  addData(String title, String description) async {
    var response = await crud.postData(AppLink.createadv, {
      'title': title,
      'description': description,
    });
    return response.fold((l) => l, (r) => r);
  }
}
