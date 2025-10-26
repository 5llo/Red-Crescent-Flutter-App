import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/core/class/statusrequest.dart';
import 'package:red_crescent/data/datasource/remote/user/userdata.dart';
import 'package:red_crescent/data/model/user/user_model.dart';

class ProfileController extends GetxController {
  ProfileData data = ProfileData(Get.find());

  UserModel? user;

  // Controllers for the text fields
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;

  Statusrequest statusRequest = Statusrequest.loading;
  bool isEditing = false;

  @override
  void onInit() {
    super.onInit();
    _initControllers();
    getProfile();
  }

  void _initControllers() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    addressController = TextEditingController();
  }

  Future<void> getProfile() async {
    statusRequest = Statusrequest.loading;
    update();

    var response = await data.getProfile();

    if (response is Map && response['status'] == 'success') {
      user = UserModel.fromJson(response['data']);
      // Update text controllers
      nameController.text = user?.name ?? '';
      emailController.text = user?.email ?? '';
      phoneController.text = user?.phone ?? '';
      addressController.text = user?.address ?? '';
      statusRequest = Statusrequest.success;
    } else {
      statusRequest = Statusrequest.failure;
    }

    update();
  }

  Future<bool> updateProfile() async {
    statusRequest = Statusrequest.loading;
    update();

    // Prepare data to send
    Map<String, dynamic> updatedData = {
      "full_name": nameController.text,
      "email": emailController.text,
      "phone": phoneController.text,
      "address": addressController.text,
    };

    var response = await data.updateProfile(updatedData);

    if (response is Map && response['status'] == 'success') {
      user = UserModel.fromJson(response['data']);
      statusRequest = Statusrequest.success;
      isEditing = false; // close editing mode
      update();
      return true;
    } else {
      statusRequest = Statusrequest.failure;
      update();
      return false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.onClose();
  }

  // Toggle editing mode
  void toggleEditing() {
    isEditing = !isEditing;
    update();
  }
}
