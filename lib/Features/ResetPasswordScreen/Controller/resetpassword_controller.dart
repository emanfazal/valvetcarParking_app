import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController(); // Password controller
  RxBool isLoading = false.obs;

  String emailPattern =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

  void resetPassword() async {
    // Email validation
    if (emailCtrl.text.isEmpty) {
      Get.snackbar("Error", "Please enter your email or username");
      return;
    }

    RegExp emailRegExp = RegExp(emailPattern);

    if (!emailRegExp.hasMatch(emailCtrl.text)) {
      Get.snackbar("Error", "Please enter a valid email address");
      return;
    }






    // If validations pass, simulate loading
    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 2)); // Simulate an API request

    isLoading.value = false;

    Get.snackbar("Success", "Password reset link sent!");
  }
}
