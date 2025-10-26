import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class Testdata {
   Crud crud;

   Testdata(this.crud);

   getdata()async{
     var response = await crud.postData(AppLink.test, {});
      return  response.fold((l)=>l, (r)=>r);
   }
}