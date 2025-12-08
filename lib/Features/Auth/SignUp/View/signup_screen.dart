import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/AppTheme/app_colors.dart';
import '../../../../core/AppTheme/text_styles.dart';
import '../../../../core/utils/Helpers/responsive_helpers.dart';
import '../../../../core/widgets/Buttons/PrimaryButton.dart';
import '../../../../core/widgets/Buttons/SocialButton.dart';
import '../../../../core/widgets/TextFields/CustomTextField.dart';
import '../../../../generated/assets.dart';
import '../Controller/signup_controller.dart';

class SignupScreen extends GetView<SignupController> {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(ResponsiveHelper.getResponsiveWidth(context, 20)), // Adjust padding for responsiveness
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Container(
                      width: MediaQuery.of(context).size.width*0.08,
                      height: MediaQuery.of(context).size.height*0.08,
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


                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Sign Up",
                            style: AppTextStyles.blacktitle28,
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "Join Us Today!",
                            style: TextStyle(
                              color: AppColors.textLight,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 50),
                  ],
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  hint: "Username",
                  controller: controller.usernameCtrl,
                  keyboardType: TextInputType.text, // Default for text input
                ),

                CustomTextField(
                  hint: "Email",
                  controller: controller.emailCtrl,
                  keyboardType: TextInputType.emailAddress, // Use email keyboard
                ),

                CustomTextField(
                  hint: "Phone Number",
                  controller: controller.phoneCtrl,
                  keyboardType: TextInputType.phone, // Phone number keyboard
                ),

                const SizedBox(height: 8),
                const Text(
                  "Please create a strong password using numbers, letters, and special characters.",
                  style: TextStyle(fontSize: 11, color: Colors.black54),
                ),

                Obx(() => CustomTextField(
                  hint: "Create Password",
                  controller: controller.passwordCtrl,
                  obscure: controller.passHidden.value,
                  suffixIcon: GestureDetector(
                    onTap: () => controller.passHidden.value =
                    !controller.passHidden.value,
                    child: Icon(controller.passHidden.value
                        ? Icons.visibility_off
                        : Icons.visibility),
                  ),
                )),

                Obx(() => CustomTextField(
                  hint: "Retype Password",
                  controller: controller.confirmPasswordCtrl,
                  obscure: controller.confirmPassHidden.value,
                  suffixIcon: GestureDetector(
                    onTap: () => controller.confirmPassHidden.value =
                    !controller.confirmPassHidden.value,
                    child: Icon(controller.confirmPassHidden.value
                        ? Icons.visibility_off
                        : Icons.visibility),
                  ),
                )),

                const SizedBox(height: 20),

                // Submit Button
                Obx(() => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : Center(
                      child: PrimaryButton(
                                        text: "Sign Up",
                                        onPressed: controller.signup,
                                      ),
                    ),
                ),

                const SizedBox(height: 18),

                const Center(child: Text("or")),

                // Social Buttons (Google, Apple)
                SocialButton(
                  text: "Continue with Google",
                  iconPath: Assets.iconsGoogle,
                  onPressed: () {},
                ),

                SocialButton(
                  text: "Continue with Apple",
                  iconPath: Assets.iconsApple,
                  onPressed: () {},
                ),

                const SizedBox(height: 15),

                // Sign In link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:  [
                    Text("Already have an account?",
                        style: TextStyle(color: Colors.black54)),
                    SizedBox(width: 6),
                    TextButton(
                      onPressed: () {
                       Get.toNamed('/login');
                      },
                      child: const Text(
                        "Sign In",
                        style: TextStyle(
                          color: AppColors.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    )                    ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
