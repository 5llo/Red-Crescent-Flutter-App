// import 'package:red_crescent/core/class/crud.dart';

import 'package:red_crescent/core/class/crud.dart';
import 'package:get/get.dart';

class Mybinding extends Bindings{
  @override
  void dependencies() {
     // Get.lazyPut(()=>LogincontrollerImp(),fenix: true);
 // Get.lazyPut(()=>SignupcontorllerImp(),fenix: true);
 
    Get.put(Crud());
  
  }

}