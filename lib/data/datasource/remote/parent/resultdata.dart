import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class Resultdata {
  Crud crud;

  Resultdata(this.crud);

  getdata(String childrenId) async {
    var response = await crud
        .postData(AppLink.getresult,{"student_id" : childrenId});
    return response.fold((l) => l, (r) => r);
  }
  getposts(String childrenId) async {
    var response = await crud
        .postData(AppLink.getSchoolsClassesDivisionPost,{"student_id" : childrenId});
    return response.fold((l) => l, (r) => r);
  }
}