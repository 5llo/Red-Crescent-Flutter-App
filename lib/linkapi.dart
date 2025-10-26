import 'package:get/get.dart';

 class AppLink extends GetxController {


  static String orginal = "http://10.144.161.184:8000";
  // static String orginal = "https://1faadd3d1af8.ngrok-free.app";





  // Getters so that they update dynamically when orginal changes
  static String  server = "$orginal/api";
  static String  test = "$server/test";
  static String  signup = "$server/register";
  static String  login = "$server/login";
  static String  getpoints = "$server/get-all-medical-points";
  static String  getAllDoctors = "$server/get-all-doctors";
  static String  receivingPoints = "$server/get-receiving-points";
  static String  receivingSchedule = "$server/get-receiving-schedule/1";
  static String  ambulances = "$server/ambulances";
  // التبرعات
  static String getAllDonations = "$server/donations";      // GET
  static String createDonation = "$server/donations";       // POST
  static String updateDonation = "$server/donations";       // PUT مع /{id}
  static String deleteDonation = "$server/donations";       // DELETE مع /{id}

 static String getAllVolunteers = "$server/volunteers";
  static String createVolunteer = "$server/volunteers";
  static String updateVolunteer = "$server/volunteers"; // + /id/update
  static String deleteVolunteer = "$server/volunteers"; // + /id/delete

 static  String getUserProfile = "$server/user/profile";
  static  String updateUserProfile = "$server/user/profile/update";

  static  String medicalPoints = "$server/medical-points";
  static  String createMedicalPoint = "$server/create-medical-point";
  static  String deleteMedicalPoint = "$server/delete-medical-point";
  static  String updateMedicalPoint = "$server/update-medical-point";



  static  String getdoctorsforadmin = "$server/doctors";
 static  String doctors = "$server/doctors";
  static  String createDoctor = "$doctors/create";
  static  String updateDoctor = "$doctors/update";
  static  String deleteDoctor = "$doctors/delete";

static  String adminambulances = "$server/admin/ambulances";
  static  String adminaddAmbulance = "$server/admin/ambulances";
  static  String adminupdateAmbulance = "$server/admin/ambulances";
  static  String admindeleteAmbulance = "$server/admin/delete-ambulance";

 static String donationsforadmin = "$server/admin/donations";

 static  String users = "$server/users";
  static String updateUserCategory(int id) => "$server/users/$id/category";



static  String volunteers = "$server/adminvolunteers";
  static  String updateVolunteeradmin = "$server/adminvolunteers/update";
  static  String deleteVolunteeradmin = "$server/adminvolunteers";



 static  String receivingPointsforadmin = "$server/receiving-points";
  static  String receivingPointsAdd = "$server/receiving-points/store";
  static  String receivingPointsUpdate = "$server/receiving-points/update";
  static  String receivingPointsDelete = "$server/receiving-points/delete";





  static  String receivingSchedules = "$server/admin/receiving-schedules";
  static  String updateReceivingSchedule = "$server/admin/admin/receiving-schedules/update";
































  static String  userhomepage = "$server/user/home";
  static String  reversemeal = "$server/reverse-meal";
  static String  reservation = "$server/reservation";
  static String  notifications = "$server/notifications";
  static String  chargeorder = "$server/charge-order";
  static String  rooms = "$server/rooms";
  static String  reserveroom = "$server/reserve-room";
  static String  mealreversations = "$server/meal-reverses";
  static String  reversationbytype = "$server/reservations/general";
  static String  viewRoomReservations = "$server/my-room-reserves";
  ////////for ad : 
  static String  adminhomedata = "$server/admin/stats";
  static String  admindeleteadv = "$server/admin/delete-advertisement";
  static String  createadv = "$server/ads";
  static String  adminGetChargeOrders = "$server/admin/charge-orders";
  static String  adminUpdateChargeOrder = "$server/admin/charge-orders/update-status";
  static String  showreversation = "$server/admin/show-reservation";
  static String  showmealorder = "$server/admin/reverse-meals";
  static String  storeandindex = "$server/admin/rooms";
  static String  updateroom = "$server/room/update";
  static String  getusersforadmin = "$server/admin/users-orders";
  static String  deleteuserforadmin = "$server/admin/users/delete";
  static String  catimage = "$orginal/categories";
  static String  prodimage = "$orginal/products";
  static String  products = "$server/product-category";
  static String  togglefavourite = "$server/product/togglefavourite";
  static String  favorite = "$server/favourites";
  static String  search = "$server/product/search";
  static String  cardtview = "$server/cart";
  static String  cardadd = "$server/cart/add";
  static String  carddelete = "$server/cart/delete";
  static String  businfo = "$server/getDriverStudents";
  static String  getWeekSchedule = "$server/getWeek_Schedule";
  static String  getstudentandoralgrade = "$server/getstudent-andoralgrade";
  static String  sendstateandoralgrade = "$server/setstudentsattendancesandoralgrade";
  static String  gettopstudents = "$server/getTopFeaturedStudents";
  static String  getstudentswithdetails = "$server/getALLStudentInfo";
  static String  updateStudentGrades = "$server/updateStudentGrades";
  static String  sendallgradeforallstudents = "$server/updateGradesForDivision";
  static String  gethomeworks = "$server/teacher/homeworks";
  static String  uploadhomework = "$server/homeworks";
  static String  getchildrenforparents = "$server/childrenByParent";
  static String  getresult = "$server/showFinallyResult";
  static String  gethomeworkForParent = "$server/getHomeWorkForStudent";
  static String  getWeekScheduleForparent = "$server/getWeekScheduleByStudent";
  static String  getExamScheduleByStudent = "$server/getExamScheduleByStudent";
  static String  getSchoolsClassesDivisionPost = "$server/getSchoolsClassesDivisionPost";
}
