import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/teacher/homescreenteachercontroller.dart';
import 'package:red_crescent/view/widget/user/customnavbar.dart';

class Homescreenteacherpage extends StatelessWidget {
  const Homescreenteacherpage({super.key});


  @override
  Widget build(BuildContext context) {
    
    Get.put(HomescreenteachercontrollerImp());
    return  GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); 
      },
      child: GetBuilder<HomescreenteachercontrollerImp>(
          builder: (basiccontroller) => Scaffold(
             
            
              bottomNavigationBar: const CustomButtonNavbar(),
              body: basiccontroller.listPage.elementAt(basiccontroller.currentpage))),
    );
  }
}
