import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class ReceivingScheduleData {
  Crud crud;
  ReceivingScheduleData(this.crud);

  getData() async {
    var response = await crud.getData(AppLink.receivingSchedule);
    return response.fold((l) => l, (r) => r);
  }
}
