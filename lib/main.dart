import 'package:red_crescent/binding.dart';
import 'package:red_crescent/controller/settingscontroller.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/core/services/services.dart';
import 'package:red_crescent/routes.dart';
import 'package:red_crescent/themes/text_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_localizations/flutter_localizations.dart';  // <-- استيراد هذا
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();

  Get.put(Settingscontroller());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Settingscontroller>(
      builder: (controller) {
        return GetMaterialApp(
          locale: const Locale('ar'),
          debugShowCheckedModeBanner: false,
          title: 'hotel - App',
localizationsDelegates: const [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
          // الوضع الفاتح
          theme: ThemeData(
            appBarTheme: const AppBarTheme(
              elevation: 6,
              titleTextStyle: AppTextStyles.cairo16semi,
              backgroundColor: AppColor.primary,
              foregroundColor: Colors.white,
              shadowColor: AppColor.color2,
            ),
            fontFamily: "Cairo",
            scaffoldBackgroundColor:  Colors.white
,
          ),

          // الوضع الداكن
          

          // التبديل بين Light و Dark حسب الكنترولر
          // themeMode: controller.isDarkMode ? ThemeMode.dark : ThemeMode.light,

          // builder: (context, child) {
          //   return Stack(
          //     children: [
          //       Image.asset(
          //         AppImageassets.registerscreen,
          //         fit: BoxFit.cover,
          //         width: double.infinity,
          //         height: double.infinity,
          //       ),
          //       child ?? const SizedBox(),
          //     ],
          //   );
          // },

          getPages: routes,
          initialBinding: Mybinding(),
        );
      },
    );
  }
}
