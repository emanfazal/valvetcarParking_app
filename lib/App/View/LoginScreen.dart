import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../generated/assets.dart';
import '../AppTheme/AppColors.dart';
import '../AppTheme/TextStyles.dart';
import '../Components/CustomWidgets/Buttons/PrimaryButton.dart';
import '../Components/CustomWidgets/Buttons/SocialButton.dart';
import '../Components/CustomWidgets/TextFields/CustomTextField.dart';
import '../Controllers/LoginController.dart';


class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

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

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // top header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 24,
                      width: 24,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(Icons.close, size: 16)),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextButton(
                      onPressed: () {
                        controller.GotoSignup();
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  )

                ],
              ),

              const SizedBox(height: 10),

              Image.asset(Assets.imagesPrimaryLogo, height: 80),

              const SizedBox(height: 10),

              Text(
                "Login",
                style: AppTextStyles.bodyMediumBold,
              ),
SizedBox(height: 10,),
               Text(
                "Enter Your Credentials",
                style: AppTextStyles.subtitle,
              ),

              const SizedBox(height: 20),

              CustomTextField(
                hint: "Email or Phone number",
                controller: controller.emailCtrl,
              ),

              Obx(
                    () => CustomTextField(
                  hint: "Password",
                  controller: controller.passCtrl,
                  obscure: controller.isPasswordHidden.value,
                  suffixIcon: GestureDetector(
                    onTap: () {
                      controller.isPasswordHidden.value =
                      !controller.isPasswordHidden.value;
                    },
                    child: Icon(
                      controller.isPasswordHidden.value
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Obx(
                    () => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : PrimaryButton(
                  text: "Sign In",
                  onPressed: controller.loginUser,
                ),
              ),

              const SizedBox(height: 20),

              const Text("or", style: TextStyle(color: Colors.black54)),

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
                children: [
                  const Text("Do not remember Password?",
                      style: TextStyle(color: AppColors.textLight)),
                  const SizedBox(width: 6),
                  TextButton(
                   onPressed:(){
                     controller.GotoForgotPassword();
                   },
                    child: const Text(
                      "Forgot",
                      style: TextStyle(color: AppColors.primary,   decoration: TextDecoration.underline,),
                    ),
                  ),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
