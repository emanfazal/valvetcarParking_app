import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/AppTheme/app_colors.dart';
import '../../../core/utils/Helpers/responsive_helpers.dart';
import '../../../core/widgets/Buttons/primary_button.dart';
import '../../../core/widgets/TextFields/custom_textfield.dart';
import '../Controller/setupcar_controller.dart';
import '../Widgets/SetupComponents/imageupload_box.dart';


class SetupCarScreen extends GetView<SetupCarController> {
  const SetupCarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(ResponsiveHelper.getResponsiveWidth(context, 20)),
            child: Column(
              children: [
                // Title
                Text(
                  "Setup Car",
                  style: TextStyle(
                    fontSize: ResponsiveHelper.getResponsiveFontSize(context, 22),
                    fontWeight: FontWeight.bold,
                  ),
                ),
        
                const SizedBox(height: 15),
        
                // Image Upload Box
                Obx(() => ImageUploadBox(
                  imagePath: controller.carImagePath.value.isNotEmpty
                      ? controller.carImagePath.value
                      : null,
                  onTap: () {},
                )),
        
                // Car Name TextField
                CustomTextField(
                  hint: "Car Name",
                  controller: controller.carNameCtrl,
                ),
        
                // Model TextField
                CustomTextField(
                  hint: "Model",
                  controller: controller.modelCtrl,
                  keyboardType: TextInputType.phone,

                ),
        
                CustomTextField(
                  hint: "Car Plate Number",
                  controller: controller.carPlateCtrl,
                  keyboardType: TextInputType.phone,

                ),
        
                CustomTextField(
                  hint: "Car Colour",
                  controller: controller.carColorCtrl,
                ),
        
                const SizedBox(height: 20),
        
                // Add Button with responsiveness
                Obx(() => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : PrimaryButton(
                  text: "Add",
                  onPressed: controller.addCar,
                )),
        
                const SizedBox(height: 12),
        
                GestureDetector(
                  onTap: controller.skipSetup,
                  child: Text(
                    "Setup Later!",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      decoration: TextDecoration.underline,
                      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),  // Make font responsive
                    ),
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
