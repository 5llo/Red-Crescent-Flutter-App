import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class UserData {
  Crud crud;
  UserData(this.crud);

  // API: جلب المستخدمين
  Future<dynamic> getUsers() async {
    var response = await crud.getData(AppLink.getusersforadmin);
    return response.fold((l) => l, (r) => r);
  }

  // API: حذف مستخدم
  Future<dynamic> deleteUser(int userId) async {
    var response = await crud.postData(AppLink.deleteuserforadmin, {
      'user_id': userId.toString(),
    });
    return response.fold((l) => l, (r) => r);
  }

}
