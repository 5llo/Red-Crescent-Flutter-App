import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/linkapi.dart';

class Busdata {
   Crud crud;

   Busdata(this.crud);

   getdata()async{
     var response = await crud.getData(AppLink.businfo);
      return  response.fold((l)=>l, (r)=>r);
   }}