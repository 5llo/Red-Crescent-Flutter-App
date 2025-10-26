// lib/data/datasource/remote/admin/adminhomedata.dart
import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class AdminHomeData {
  Crud crud;
  AdminHomeData(this.crud);

  Future<dynamic> getAdminDashboard() async {
    var response = await crud.getData(AppLink.adminhomedata);
    return response.fold((l) => l, (r) => r);
  }
}
