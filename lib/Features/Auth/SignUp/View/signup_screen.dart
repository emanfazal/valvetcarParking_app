import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/AppTheme/app_colors.dart';
import '../../../../core/AppTheme/text_styles.dart';
import '../../../../core/utils/Helpers/responsive_helpers.dart';
import '../../../../core/widgets/Buttons/primary_button.dart';
import '../../../../core/widgets/Buttons/social_button.dart';
import '../../../../core/widgets/TextFields/custom_textfield.dart';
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
            padding:
            EdgeInsets.all(ResponsiveHelper.getResponsiveWidth(context, 20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ======= TOP BAR =======
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width * 0.08,
                      height: MediaQuery.of(context).size.height * 0.08,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () => Get.back(),
                        icon: const Icon(Icons.arrow_back_rounded),
                        padding: EdgeInsets.zero,
                        iconSize: 24,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Sign Up", style: AppTextStyles.blacktitle28),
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

                /// ======= USERNAME =======
                Obx(() => CustomTextField(
                  hint: "Username",
                  controller: controller.usernameCtrl,
                  keyboardType: TextInputType.text,
                  showError: controller.usernameError.value,
                  errorMessage: "Username is required",
                )),

                /// ======= EMAIL =======
                Obx(() => CustomTextField(
                  hint: "Email",
                  controller: controller.emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  showError: controller.emailError.value,
                  errorMessage: "Valid email is required",
                )),

                /// ======= PHONE =======
                Obx(() => CustomTextField(
                  hint: "Phone Number",
                  controller: controller.phoneCtrl,
                  keyboardType: TextInputType.phone,
                  showError: controller.phoneError.value,
                  errorMessage: "Phone number is required",
                )),

                const SizedBox(height: 8),

                const Text(
                  "Please create a strong password using numbers, letters, and special characters.",
                  style: TextStyle(fontSize: 11, color: Colors.black54),
                ),

                /// ======= PASSWORD =======
                Obx(() => CustomTextField(
                  hint: "Create Password",
                  controller: controller.passwordCtrl,
                  obscure: controller.passHidden.value,
                  showError: controller.passwordError.value,
                  errorMessage:
                  "Password must be at least 8 characters with letters and numbers",
                  suffixIcon: GestureDetector(
                    onTap: () => controller.passHidden.value =
                    !controller.passHidden.value,
                    child: Icon(controller.passHidden.value
                        ? Icons.visibility_off
                        : Icons.visibility),
                  ),
                )),

                /// ======= CONFIRM PASSWORD =======
                Obx(() => CustomTextField(
                  hint: "Retype Password",
                  controller: controller.confirmPasswordCtrl,
                  obscure: controller.confirmPassHidden.value,
                  showError: controller.confirmPasswordError.value,
                  errorMessage: "Passwords must match",
                  suffixIcon: GestureDetector(
                    onTap: () => controller.confirmPassHidden.value =
                    !controller.confirmPassHidden.value,
                    child: Icon(controller.confirmPassHidden.value
                        ? Icons.visibility_off
                        : Icons.visibility),
                  ),
                )),

                const SizedBox(height: 20),

                /// ======= SIGNUP BUTTON =======
                Obx(() => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : Center(
                  child: PrimaryButton(
                    text: "Sign Up",
                    onPressed: controller.signup,
                  ),
                )),

                const SizedBox(height: 18),

                /// ======= OR DIVIDER =======
                const Center(child: Text("or")),

                /// ======= SOCIAL BUTTONS =======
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

                /// ======= LOGIN LINK =======
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account?",
                      style: TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(width: 6),
                    TextButton(
                      onPressed: () => Get.toNamed('/login'),
                      child: const Text(
                        "Sign In",
                        style: TextStyle(
                          color: AppColors.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
