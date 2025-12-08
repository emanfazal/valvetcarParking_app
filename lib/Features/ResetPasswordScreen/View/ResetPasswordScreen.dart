import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/AppTheme/app_colors.dart';
import '../../../core/AppTheme/text_styles.dart';
import '../../../core/utils/Helpers/responsive_helpers.dart';
import '../../../core/widgets/Buttons/PrimaryButton.dart';
import '../../../core/widgets/TextFields/CustomTextField.dart';
import '../Controller/resetpassword_controller.dart';

class ResetPasswordScreen extends GetView<ResetPasswordController> {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Padding(
          padding: const EdgeInsets.only(top: 10, left: 10),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with back button
                Row(
                  children: [
                    Container(
                      width: ResponsiveHelper.getResponsiveWidth(context, 50),
                      height: ResponsiveHelper.getResponsiveHeight(context, 50),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: const Icon(Icons.arrow_back_rounded),
                        padding: EdgeInsets.zero,
                        iconSize: 24,
                      ),
                    ),
                    const SizedBox(
                      width: 70,
                    ),
                    Center(
                      child: Text(
                        "Reset Password",
                        style: AppTextStyles.blacktitle28,
                      ),
                    ),
                  ],
                ),
                const Text(
                  "Recover Your Access",
                  style: TextStyle(
                    color: AppColors.textLight,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 25),

                // Email or Username TextField
                CustomTextField(
                  hint: "Email or username",
                  controller: controller.emailCtrl,
                ),
                const SizedBox(height: 20),

                // Reset Password Button or Loading Indicator
                Obx(() => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : PrimaryButton(
                  text: "Reset Password",
                  onPressed: controller.resetPassword,
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
