import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final usernameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  RxBool passHidden = true.obs;
  RxBool confirmPassHidden = true.obs;
  RxBool isLoading = false.obs;

  // Email validation regex
  final String emailPattern =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  late final RegExp emailRegExp;

  // Password validation: at least 8 characters, one letter, and one number
  final String passwordPattern =
      r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*?&]{8,}$';
  late final RegExp passwordRegExp;

  @override
  void onInit() {
    super.onInit();

    // Initialize the RegExp objects here instead of the initializer list
    emailRegExp = RegExp(emailPattern);
    passwordRegExp = RegExp(passwordPattern);
  }

  bool validate() {
    if (usernameCtrl.text.isEmpty ||
        emailCtrl.text.isEmpty ||
        phoneCtrl.text.isEmpty ||
        passwordCtrl.text.isEmpty ||
        confirmPasswordCtrl.text.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return false;
    }

    if (!emailRegExp.hasMatch(emailCtrl.text)) {
      Get.snackbar("Error", "Please enter a valid email address");
      return false;
    }

    if (!passwordRegExp.hasMatch(passwordCtrl.text)) {
      Get.snackbar(
          "Error",
          "Password must be at least 8 characters long, include one letter, and one number");
      return false;
    }

    if (passwordCtrl.text != confirmPasswordCtrl.text) {
      Get.snackbar("Error", "Passwords do not match");
      return false;
    }

    return true;
  }

  void signup() async {
    if (!validate()) return;

    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 2)); // Fake API call

    isLoading.value = false;
    Get.toNamed('/setup-car');  // Navigate to SetupCar screen

    Get.snackbar("Success", "Account created successfully!");
  }
}
