// ignore_for_file: file_names

import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class FavoriteData {
   Crud crud;

   FavoriteData(this.crud);

   togglefavourite(String prodId)async{
     var response = await crud.postData(AppLink.togglefavourite, {"prodId":prodId});
      return  response.fold((l)=>l, (r)=>r);
   }

}