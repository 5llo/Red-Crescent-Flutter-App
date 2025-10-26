import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class UserData {
  final Crud crud;

  UserData(this.crud);

  // جلب جميع المستخدمين
  getAllUsers() async {
    var response = await crud.getData(AppLink.users);
    return response.fold((l) => l, (r) => r);
  }

  // تحديث فئة المستخدم عبر POST
  updateUserCategory(int id, String category) async {
    var response = await crud.postData(AppLink.updateUserCategory(id), {"category": category});
    return response.fold((l) => l, (r) => r);
  }
}
