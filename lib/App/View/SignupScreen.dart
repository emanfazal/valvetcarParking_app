import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../generated/assets.dart';
import '../AppTheme/AppColors.dart';
import '../AppTheme/TextStyles.dart';
import '../Components/CustomWidgets/Buttons/PrimaryButton.dart';
import '../Components/CustomWidgets/Buttons/SocialButton.dart';
import '../Components/CustomWidgets/TextFields/CustomTextField.dart';
import '../Controllers/SignupController.dart';


class SignupScreen extends GetView<SignupController> {
  const SignupScreen({super.key});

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
              Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                /// LEFT BACK BUTTON
                Container(
                  width: 50,   // same width as right spacer
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_back, size: 22),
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

                const SizedBox(
                  width: 50,  // matches left button width
                ),
              ],
            ),


              const SizedBox(height: 20),

                CustomTextField(
                  hint: "Username",
                  controller: controller.usernameCtrl,
                ),

                CustomTextField(
                  hint: "Email",
                  controller: controller.emailCtrl,
                ),

                CustomTextField(
                  hint: "Phone Number",
                  controller: controller.phoneCtrl,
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

                Obx(() => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : PrimaryButton(
                  text: "Sign Up",
                  onPressed: controller.signup,
                )),

                const SizedBox(height: 18),

                const Center(child: Text("or")),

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

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text("Already have an account?",
                        style: TextStyle(color: Colors.black54)),
                    SizedBox(width: 6),
                    Text("Sign In", style: TextStyle(color:AppColors.primary, decoration: TextDecoration.underline,)),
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
