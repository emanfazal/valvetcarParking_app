import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final usernameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  // Reactive state
  RxBool passHidden = true.obs;
  RxBool confirmPassHidden = true.obs;
  RxBool isLoading = false.obs;

  // Field-level error states
  RxBool usernameError = false.obs;
  RxBool emailError = false.obs;
  RxBool phoneError = false.obs;
  RxBool passwordError = false.obs;
  RxBool confirmPasswordError = false.obs;

  // Patterns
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

  bool validate() {
    // Reset reactive errors
    usernameError.value = usernameCtrl.text.isEmpty;
    emailError.value = emailCtrl.text.isEmpty;
    phoneError.value = phoneCtrl.text.isEmpty;
    passwordError.value = passwordCtrl.text.isEmpty;
    confirmPasswordError.value = confirmPasswordCtrl.text.isEmpty;

    // Check empty fields first
    if (usernameError.value ||
        emailError.value ||
        phoneError.value ||
        passwordError.value ||
        confirmPasswordError.value) {
      Get.snackbar("Error", "All fields are required");
      return false;
    }

    // Format validations
    if (!emailRegExp.hasMatch(emailCtrl.text)) {
      emailError.value = true;
      Get.snackbar("Error", "Please enter a valid email address");
      return false;
    }

    if (!passwordRegExp.hasMatch(passwordCtrl.text)) {
      passwordError.value = true;
      Get.snackbar(
        "Error",
        "Password must be at least 8 characters long, include one letter, and one number",
      );
      return false;
    }

    if (passwordCtrl.text != confirmPasswordCtrl.text) {
      confirmPasswordError.value = true;
      Get.snackbar("Error", "Passwords do not match");
      return false;
    }

    return true;
  }

  void signup() async {
    if (!validate()) return;

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));

    isLoading.value = false;

    // Clear all fields
    usernameCtrl.clear();
    emailCtrl.clear();
    phoneCtrl.clear();
    passwordCtrl.clear();
    confirmPasswordCtrl.clear();

    // Reset errors
    usernameError.value = false;
    emailError.value = false;
    phoneError.value = false;
    passwordError.value = false;
    confirmPasswordError.value = false;

    Get.offAllNamed('/setup-car');
    Get.snackbar("Success", "Account created successfully!");
  }
}
