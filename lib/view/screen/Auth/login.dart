import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/Auth/logincontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/core/constant/imageassets.dart';
import 'package:red_crescent/core/constant/routes.dart';
import 'package:red_crescent/themes/text_theme.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LogincontrollerImp());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: GetBuilder<LogincontrollerImp>(
            builder: (controller) => HandlingDataRequest(
              statusrequest: controller.statusrequest!,
              widget: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Form(
                  key: controller.formstate,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 24),

                      /// Logo
                      Center(
                        child: Hero(
                          tag: "app_logo",
                          child: Image.asset(
                            AppImageassets.logo,
                            height: 120,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      /// Title
                      Text(
                        "تسجيل الدخول",
                        style: AppTextStyles.cairo20Bold.copyWith(
                          color: AppColor.primary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),

                      /// Email Field
                      _CustomTextField(
                        controllerfield: controller.email,
                        hinttext: ' بريدك الإلكتروني او رقم الهاتف',
                        labeltext: 'البريد الإلكتروني',
                        validatetype: 'email',
                        icon: Icons.email_outlined,
                        ispass: false,
                        typenumber: false,
                      ),
                      const SizedBox(height: 16),

                      /// Password Field
                      _CustomTextField(
                        controllerfield: controller.password,
                        hinttext: 'أدخل كلمة المرور',
                        labeltext: 'كلمة المرور',
                        validatetype: 'password',
                        icon: Icons.lock_outline,
                        ispass: true,
                        typenumber: false,
                      ),

                      /// Forgot Password
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            foregroundColor: AppColor.primary,
                          ),
                          child: const Text(
                            "نسيت كلمة المرور؟",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      /// Login Button
                      ElevatedButton(
                        // onPressed: controller.login,
                        onPressed: () {
                         controller.login();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          'تسجيل الدخول',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 16),

                      /// Create account link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("ليس لديك حساب؟",
                              style: AppTextStyles.cairo14),
                          InkWell(
                            onTap: controller.toPageSignUp,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 6),
                              child: Text(
                                "إنشاء حساب",
                                style: AppTextStyles.cairo14Bold.copyWith(
                                  color: AppColor.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      /// Divider
                      const Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey)),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text("أو المتابعة بواسطة",
                                style: TextStyle(color: Colors.grey)),
                          ),
                          Expanded(child: Divider(color: Colors.grey)),
                        ],
                      ),
                      const SizedBox(height: 16),

                      /// Social Buttons
                      _socialLoginButton(
                        iconPath: AppImageassets.google,
                        text: "تسجيل الدخول باستخدام Google",
                        onPressed: () {
                          Get.offAllNamed(AppRoute.onBoarding);
                        },
                      ),
                      const SizedBox(height: 12),
                      _socialLoginButton(
                        iconPath: AppImageassets.apple2,
                        text: "تسجيل الدخول باستخدام Facebook",
                        onPressed: () {
                        
                        },
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Social login button (Professional look)
  Widget _socialLoginButton({
    required String iconPath,
    required String text,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 33,
              height: 33,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: SvgPicture.asset(iconPath),
            ),
            const SizedBox(width: 16),

            // Text
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom text field (white background, soft borders)
class _CustomTextField extends StatelessWidget {
  final TextEditingController? controllerfield;
  final String hinttext;
  final String labeltext;
  final String validatetype;
  final IconData icon;
  final bool ispass;
  final bool typenumber;

  const _CustomTextField({
    this.controllerfield,
    required this.hinttext,
    required this.labeltext,
    required this.validatetype,
    required this.icon,
    required this.ispass,
    required this.typenumber,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xffD32F2F);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labeltext,
          style: AppTextStyles.cairo14Bold.copyWith(color: Colors.black87),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controllerfield,
          obscureText: ispass,
          keyboardType:
              typenumber ? TextInputType.number : TextInputType.emailAddress,
          validator: (val) =>
              val == null || val.isEmpty ? 'هذا الحقل مطلوب' : null,
          decoration: InputDecoration(
            hintText: hinttext,
            prefixIcon: Icon(icon, color: primaryColor),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: primaryColor, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
