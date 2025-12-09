import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  // TextField controllers
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  // Observables
  RxBool isPasswordHidden = true.obs;
  RxBool isLoading = false.obs;

  // Reactive error indicators
  RxBool emailError = false.obs;
  RxBool passError = false.obs;

  // Email & Password validation patterns
  final String emailPattern =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  final String passwordPattern =
      r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*?&]{8,}$';

  late final RegExp emailRegExp;
  late final RegExp passwordRegExp;

  @override
  void onInit() {
    super.onInit();
    emailRegExp = RegExp(emailPattern);
    passwordRegExp = RegExp(passwordPattern);
  }

  // Login Validation
  bool validateInputs() {
    emailError.value = emailCtrl.text.isEmpty;
    passError.value = passCtrl.text.isEmpty;

    if (emailError.value || passError.value) {
      Get.snackbar("Error", "Please fill in all required fields");
      return false;
    }

    if (!emailRegExp.hasMatch(emailCtrl.text)) {
      emailError.value = true;
      Get.snackbar("Error", "Please enter a valid email address");
      return false;
    }

    if (!passwordRegExp.hasMatch(passCtrl.text)) {
      passError.value = true;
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
    await Future.delayed(const Duration(seconds: 2)); // Simulate API delay
    isLoading.value = false;

    emailCtrl.clear();
    passCtrl.clear();
    emailError.value = false;
    passError.value = false;

    Get.offAllNamed('/home');
    Get.snackbar("Success", "Logged in successfully!");
  }

  void gotoSignup() => Get.toNamed('/signup');
  void gotoForgotPassword() => Get.toNamed('/forgotPassword');
}
