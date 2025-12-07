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

  bool validate() {
    if (usernameCtrl.text.isEmpty ||
        emailCtrl.text.isEmpty ||
        phoneCtrl.text.isEmpty ||
        passwordCtrl.text.isEmpty ||
        confirmPasswordCtrl.text.isEmpty) {
      Get.snackbar("Error", "All fields are required");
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

    await Future.delayed(const Duration(seconds: 2)); // Fake API

    isLoading.value = false;
    Get.toNamed('/SetupCar');

    Get.snackbar("Success", "Account created successfully!");
  }
}
