import 'package:red_crescent/core/constant/routes.dart';
import 'package:red_crescent/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Mymiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  MyServices myServices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    if (myServices.sharedPreferences.getString("step") != null &&
        myServices.sharedPreferences.getString("step") == "2"
       ) {
        if( myServices.sharedPreferences.getString("type") == "user")
            {return const RouteSettings(name: AppRoute.userhomepage);} 
        if( myServices.sharedPreferences.getString("type") == "admin")
            {return const RouteSettings(name: AppRoute.adminhomepage);} 

          
          
    }
    if (myServices.sharedPreferences.getString("step") != null &&
        myServices.sharedPreferences.getString("step") == "1") {
      return const RouteSettings(name: AppRoute.login);
    }
    return null;
  }
}
