import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  // TextField controllers
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  // Observables
  RxBool isPasswordHidden = true.obs;
  RxBool isLoading = false.obs;

  // Email validation regex
  String emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  late final RegExp emailRegExp;

  // Password validation: at least 8 characters, one letter, and one number
  String passwordPattern = r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*?&]{8,}$';
  late final RegExp passwordRegExp;

  @override
  void onInit() {
    super.onInit();
    emailRegExp = RegExp(emailPattern);
    passwordRegExp = RegExp(passwordPattern);
  }

  // Login Validation
  bool validateInputs() {
    if (emailCtrl.text.isEmpty) {
      Get.snackbar("Error", "Email is required");
      return false;
    }
    if (!emailRegExp.hasMatch(emailCtrl.text)) {
      Get.snackbar("Error", "Please enter a valid email address");
      return false;
    }
    if (passCtrl.text.isEmpty) {
      Get.snackbar("Error", "Password is required");
      return false;
    }
    if (!passwordRegExp.hasMatch(passCtrl.text)) {
      Get.snackbar(
        "Error",
        "Password must be at least 8 characters long, include one letter, and one number",
      );
      return false;
    }
    return true;
  }

  // Login function
  void loginUser() async {
    if (!validateInputs()) return;

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // Simulate an API call
    isLoading.value = false;

    Get.toNamed('/home');
    Get.snackbar("Success", "Logged in successfully!");
  }

  // ✅ Navigation Functions
  void gotoSignup() {
    Get.toNamed('/signup');
  }

  void gotoForgotPassword() {
    Get.toNamed('/forgotPassword');
  }
}
