import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class ReceivingScheduleData {
  final Crud crud;
  ReceivingScheduleData(this.crud);

  Future<dynamic> getSchedules() async {
    var response = await crud.getData(AppLink.receivingSchedules);
    return response.fold((l) => l, (r) => r);
  }

  Future<dynamic> updateSchedule(Map<String, dynamic> data) async {
    var response = await crud.postData(AppLink.updateReceivingSchedule, data);
    return response.fold((l) => l, (r) => r);
  }
}
