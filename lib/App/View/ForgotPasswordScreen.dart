import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../AppTheme/AppColors.dart';
import '../AppTheme/TextStyles.dart';
import '../Components/CustomWidgets/Buttons/PrimaryButton.dart';
import '../Components/CustomWidgets/TextFields/CustomTextField.dart';
import '../Controllers/ForgotPasswordController.dart';


class ForgotPasswordScreen extends GetView<ForgotPasswordController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Container(
          width: 380,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(26),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Back Arrow Title
              Row(
                children: [
                  const Icon(Icons.arrow_back, size: 26),
                  const SizedBox(width: 63),
                  Center(
                    child: Text(
                      "Reset Password",
                      style: AppTextStyles.blacktitle28,
                    ),
                  )
                ],
              ),

              const SizedBox(height: 6),
              const Text(
                "Recover Your Access",
                style: TextStyle(   color: AppColors.textLight,
                  fontSize: 10,),
              ),

              const SizedBox(height: 25),

              CustomTextField(
                hint: "Email or username",
                controller: controller.emailCtrl,
              ),

              const SizedBox(height: 20),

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
    );
  }
}
