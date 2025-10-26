import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class SignUpData {
   Crud crud;

   SignUpData(this.crud);

   postdata(String username,String email,String password,String confirmed)async{
     var response = await crud.postData(AppLink.signup, {
      "full_name": username,
      "email":email,
      "password":password,
      "password_confirmation":confirmed,
     });
      return  response.fold((l)=>l, (r)=>r);
   }
}