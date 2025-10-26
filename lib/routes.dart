import 'package:red_crescent/core/constant/routes.dart';
import 'package:red_crescent/core/middleware/mymiddleware.dart';
import 'package:red_crescent/view/screen/Auth/login.dart';
import 'package:red_crescent/view/screen/Auth/signup.dart';
import 'package:red_crescent/view/screen/admin/adminhomepage.dart';
import 'package:red_crescent/view/screen/onboarding.dart';
import 'package:red_crescent/view/screen/splashscreen.dart';
import 'package:red_crescent/view/screen/user/doctorspage.dart';
import 'package:red_crescent/view/screen/user/mainhomepage.dart';
import 'package:get/get.dart';
import 'package:red_crescent/view/screen/user/medicalpoint.dart';
// import 'package:path/path.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(

     name: "/",
    // page: () => const Homepagevisitor(),
      page: () => const SplashScreen(),
    middlewares: [Mymiddleware()]
      ),
  GetPage(name: AppRoute.login, page: () => const Login()),
  GetPage(name: AppRoute.onBoarding, page: () => const OnBoarding()),
  GetPage(name: AppRoute.signUp, page: () => const Signup()),
  GetPage(name: AppRoute.adminhomepage, page: () =>  Adminhomepage()),
  GetPage(name: AppRoute.userhomepage, page: () => const Homescreenteacherpage()),
  GetPage(name: AppRoute.homepage, page: () => const Homescreenteacherpage()),
  GetPage(name: AppRoute.medicalpoint, page: () => const MedicalPointPage()),
  GetPage(name: AppRoute.doctorspage, page: () => const DoctorsPage()),

];