import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/teacher/homescreenteachercontroller.dart';
import 'package:red_crescent/core/constant/color.dart';

class CustomButtonNavbar extends StatelessWidget {
  const CustomButtonNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    double iconSize = MediaQuery.of(context).size.width * 0.055;
    double fontSize = MediaQuery.of(context).size.width * 0.028;

    return GetBuilder<HomescreenteachercontrollerImp>(
      builder: (controller) {
        return BottomAppBar(
          color: Colors.white,
          elevation: 10,
          shadowColor: Colors.grey.shade300,
          shape: const CircularNotchedRectangle(),
          notchMargin: 8,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4), 
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround, 
              children: List.generate(controller.listPage.length, (i) {
                return CustomBottomAppBarItem(
                  text: controller.titlebutomapbarlist[i]["title"],
                  icon: controller.titlebutomapbarlist[i]["icon"],
                  iconSize: iconSize,
                  fontSize: fontSize,
                  isActive: controller.currentpage == i,
                  onTap: () => controller.changePage(i),
                );
              }),
            ),
          ),
        );
      },
    );
  }
}

class CustomBottomAppBarItem extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final IconData icon;
  final bool isActive;
  final double iconSize;
  final double fontSize;

  const CustomBottomAppBarItem({
    super.key,
    required this.onTap,
    required this.text,
    required this.icon,
    required this.isActive,
    required this.iconSize,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      splashColor: Colors.transparent,
      minWidth: 60, // 👈 يقلل العرض لكل عنصر
      padding: const EdgeInsets.symmetric(vertical: 6),
      onPressed: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isActive)
            Container(
              height: 3,
              width: 25, // 👈 أصغر حتى يكون أنيق
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColor.primary, width: 2),
                ),
              ),
            ),
          if (isActive) const SizedBox(height: 4),
          Icon(icon, size: iconSize, color: isActive ? AppColor.primary : Colors.grey),
          Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              color: isActive ? AppColor.primary : Colors.grey,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
