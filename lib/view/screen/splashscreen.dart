import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/core/constant/imageassets.dart';
import 'package:red_crescent/core/constant/routes.dart';
import 'package:red_crescent/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _startSplash();
  }

  Future<void> _startSplash() async {
    // الانتظار لمدة ثانيتين
    await Future.delayed(const Duration(seconds: 3));

    Get.offNamed(AppRoute.onBoarding);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImageassets.logo, width: 200),
            const SizedBox(height: 20),
            Lottie.asset(AppImageassets.loading, width: 100, height: 100),
            const SizedBox(height: 20),
            Text(
              "الهلال الاحمر العربي السوري",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColor.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
