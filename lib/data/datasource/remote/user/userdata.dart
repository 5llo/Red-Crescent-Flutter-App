import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class ProfileData {
  Crud crud;
  ProfileData(this.crud);

  // جلب بيانات المستخدم
  Future getProfile() async {
    var response = await crud.getData(AppLink.getUserProfile);
    return response.fold((l) => l, (r) => r);
  }

  // تحديث بيانات المستخدم
  Future updateProfile(Map<String, dynamic> data) async {
    var response = await crud.postData(AppLink.updateUserProfile, data);
    return response.fold((l) => l, (r) => r);
  }
}
