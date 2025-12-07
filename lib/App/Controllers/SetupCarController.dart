import 'dart:io';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SetupCarController extends GetxController {
  final carNameCtrl = TextEditingController();
  final modelCtrl = TextEditingController();
  final carPlateCtrl = TextEditingController();
  final carColorCtrl = TextEditingController();

  RxString carImagePath = ''.obs;
  RxBool isLoading = false.obs;

  // final ImagePicker picker = ImagePicker();
  //
  // Future<void> pickCarImage() async {
  //   final XFile? image = await picker.pickImage(source: ImageSource.gallery);
  //   if (image != null) {
  //     carImagePath.value = image.path;
  //   }
  // }

  void addCar() async {
    if (carNameCtrl.text.isEmpty ||
        modelCtrl.text.isEmpty ||
        carPlateCtrl.text.isEmpty ||
        carColorCtrl.text.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    isLoading.value = true;

    await Future.delayed(const Duration(seconds: 2));

    isLoading.value = false;
Get.toNamed('/home');
    Get.snackbar("Success", "Car Setup Completed!");
  }

  void skipSetup() {
    Get.toNamed('/home');
    Get.snackbar("Skipped", "You can set up your car later!");
  }
}
