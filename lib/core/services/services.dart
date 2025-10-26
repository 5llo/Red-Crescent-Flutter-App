import 'package:get/get.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/date_symbol_data_local.dart';
//here all service that i want to start when app is start
class MyServices extends GetxService{

  late SharedPreferences sharedPreferences;

  Future<MyServices> init()async{
  //  NotificationsHelper.getAccessToken();
     await initializeDateFormatting('en', null);
  timeago.setLocaleMessages('ar', timeago.ArMessages()); // ← هذا مهم!
    sharedPreferences = await SharedPreferences.getInstance();
    return this;
  }
}


initialServices()async{
 await Get.putAsync(()=>MyServices().init());
}




