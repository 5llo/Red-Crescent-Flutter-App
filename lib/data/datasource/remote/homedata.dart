import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class Homedata {
   Crud crud;

   Homedata(this.crud);

   getdata()async{
     var response = await crud.getData(AppLink.userhomepage);
      return  response.fold((l)=>l, (r)=>r);
   }
   searchData(String search)async{
     var response = await crud.postData(AppLink.search, {"query":search});
      return  response.fold((l)=>l, (r)=>r);
   }
}