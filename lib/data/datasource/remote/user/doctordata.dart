import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class DoctorData {
  Crud crud;
  DoctorData(this.crud);

  getDoctors() async {
    var response = await crud.getData(AppLink.getAllDoctors); // ضع رابط API هنا
    return response.fold((l) => l, (r) => r);
  }
}
