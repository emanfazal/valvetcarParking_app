import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../AppTheme/AppColors.dart';
import '../Components/CustomWidgets/Buttons/PrimaryButton.dart';
import '../Components/CustomWidgets/SetupComponents/ImageUploadBox.dart';
import '../Components/CustomWidgets/TextFields/CustomTextField.dart';
import '../Controllers/SetupCarController.dart';


class SetupCarScreen extends GetView<SetupCarController> {
  const SetupCarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Container(
          width: 380,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(26),
          ),

          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text(
                  "Setup Car",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 15),

                // -------- Upload Car Image --------
                Obx(() => ImageUploadBox(
                  // onTap: controller.pickCarImage,
                  imagePath: controller.carImagePath.value.isNotEmpty
                      ? controller.carImagePath.value
                      : null, onTap: () {  },
                )),

                CustomTextField(
                  hint: "Car Name",
                  controller: controller.carNameCtrl,
                ),

                CustomTextField(
                  hint: "Model",
                  controller: controller.modelCtrl,
                ),

                CustomTextField(
                  hint: "Car Plate Number",
                  controller: controller.carPlateCtrl,
                ),

                CustomTextField(
                  hint: "Car Colour",
                  controller: controller.carColorCtrl,
                ),

                const SizedBox(height: 20),

                Obx(() => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : PrimaryButton(
                  text: "Add",
                  onPressed: controller.addCar,
                )),

                const SizedBox(height: 12),

                GestureDetector(
                  onTap: controller.skipSetup,
                  child: const Text(
                    "Setup Later!",
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                        decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
