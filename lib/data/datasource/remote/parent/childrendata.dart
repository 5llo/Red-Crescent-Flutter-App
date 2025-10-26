import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class Childrendata {
  Crud crud;

  Childrendata(this.crud);

  getdata() async {
    var response = await crud
        .getData(AppLink.getchildrenforparents);
    return response.fold((l) => l, (r) => r);
  }
}