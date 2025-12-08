import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SetupCarController extends GetxController {
  // Text controllers
  final carNameCtrl = TextEditingController();
  final modelCtrl = TextEditingController();
  final carPlateCtrl = TextEditingController();
  final carColorCtrl = TextEditingController();

  // Observables
  RxString carImagePath = ''.obs;
  RxBool isLoading = false.obs;

  void addCar() async {
    if (carNameCtrl.text.isEmpty ||
        modelCtrl.text.isEmpty ||
        carPlateCtrl.text.isEmpty ||
        carColorCtrl.text.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // Simulate API call
    isLoading.value = false;

    clearFields();

    Get.offAllNamed('/home');
    Get.snackbar("Success", "Car setup completed!");
  }

  void skipSetup() {
    // Clear any partially entered data
    clearFields();

    Get.offAllNamed('/home');
    Get.snackbar("Skipped", "You can set up your car later!");
  }

  void clearFields() {
    carNameCtrl.clear();
    modelCtrl.clear();
    carPlateCtrl.clear();
    carColorCtrl.clear();
    carImagePath.value = '';
  }
}
