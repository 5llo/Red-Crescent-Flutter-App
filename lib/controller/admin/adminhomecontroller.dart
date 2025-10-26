// // lib/controller/admin/adminhomecontroller.dart
// import 'package:get/get.dart';
// import 'package:red_crescent/core/class/statusrequest.dart';
// import 'package:red_crescent/core/function/handlingdata.dart';
// import 'package:red_crescent/data/datasource/remote/admin/adminhomedata.dart';

// class AdminHomeController extends GetxController {
//   AdminHomeData adminHomeData = AdminHomeData(Get.find());

//   Statusrequest statusRequest = Statusrequest.normal;

//   int usersCount = 0;
//   int roomsCount = 0;
//   int chargeOrdersCount = 0;

//   @override
//   void onInit() {
//     fetchDashboardStats();
//     super.onInit();
//   }

//   void fetchDashboardStats() async {
//     statusRequest = Statusrequest.loading;
//     update();

//     var response = await adminHomeData.getAdminDashboard();
//     statusRequest = handlingData(response);

//     if (statusRequest == Statusrequest.success) {
//       var data = response['data'];
//       usersCount = data['users_count']-1 ?? 0;
//       roomsCount = data['rooms_count'] ?? 0;
//       chargeOrdersCount = data['order_charges_count'] ?? 0;
//     }

//     update();
//   }
// }
