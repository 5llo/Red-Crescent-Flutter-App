import 'package:flutter/material.dart';
import 'package:red_crescent/core/constant/color.dart';

class Custombuttomappbar extends StatelessWidget {
  final void Function() onPressed;
  final String textbutton;
  final IconData  icondata;
  final bool active;
  const Custombuttomappbar(
      {super.key,
      required this.onPressed,
      required this.textbutton,
      required this.icondata,
      required this.active});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
  splashColor: Colors.transparent,
  onPressed: onPressed,
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      // ✅ الحد من الأعلى (يظهر فقط إذا active = true)
      if (active)
        Container(
          height: 3,
          width: 40,
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(
                color: AppColor.primary,
                width: 2,
              ),
            ),
          ),
        ),

      // ✅ مسافة بين الحد والأيقونة
      if (active) const SizedBox(height: 6),

      // ✅ الأيقونة بصيغة SVG
      Icon(size: 22,
        icondata,
        color: active ? AppColor.primary : Colors.grey,
      ),

      // ✅ النص
      Text(
        textbutton,
        style: TextStyle(
          color: active ? AppColor.primary : Colors.grey,fontSize: 10
        ),
      ),
    ],
  ),
);
  }
}
