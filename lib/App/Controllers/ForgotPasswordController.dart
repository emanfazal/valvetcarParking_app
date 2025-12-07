import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final emailCtrl = TextEditingController();
  RxBool isLoading = false.obs;

  void resetPassword() async {
    if (emailCtrl.text.isEmpty) {
      Get.snackbar("Error", "Please enter your email or username");
      return;
    }

    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 2)); // Fake API request

    isLoading.value = false;

    Get.snackbar("Success", "Password reset link sent!");
  }
}
