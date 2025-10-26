import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class DonationData {
  Crud crud;
  DonationData(this.crud);

  // جلب كل التبرعات
  Future getDonations() async {
    var response = await crud.getData(AppLink.getAllDonations);
    return response.fold((l) => l, (r) => r);
  }

  // إنشاء تبرع أو تعديل
  Future postDonation(Map<String, dynamic> data, {String? id}) async {
    String url = id == null 
      ? AppLink.createDonation 
      : "${AppLink.updateDonation}/$id/update";

    var response = await crud.postData(url, data);
    return response.fold((l) => l, (r) => r);
  }

  // حذف تبرع
  Future deleteDonation(String id) async {
    var response = await crud.postData("${AppLink.deleteDonation}/$id/delete", {});
    return response.fold((l) => l, (r) => r);
  }
}
