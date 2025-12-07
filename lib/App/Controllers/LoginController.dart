import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  // TextField controllers
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  // Observables
  RxBool isPasswordHidden = true.obs;
  RxBool isLoading = false.obs;

  // Login Validation
  bool validateInputs() {
    if (emailCtrl.text.isEmpty) {
      Get.snackbar("Error", "Email is required");
      return false;
    }
    if (passCtrl.text.isEmpty) {
      Get.snackbar("Error", "Password is required");
      return false;
    }
    return true;
  }

  // Login function
  void loginUser() async {
    if (!validateInputs()) return;

    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 2)); // fake API

    isLoading.value = false;
Get.toNamed('/home');
    Get.snackbar("Success", "Logged in successfully!");
  }
  void GotoSignup(){
    Get.toNamed('/signup');
  }
  void GotoForgotPassword(){
    Get.toNamed('/forgotPassword');
  }
}
