import 'package:red_crescent/linkapi.dart';
import 'package:red_crescent/core/class/crud.dart';

class NotificationData {
  final Crud crud = Crud();

  Future getData() async {
    var response = await crud.getData(AppLink.notifications);
    return response.fold((l) => l, (r) => r);
  }
}
