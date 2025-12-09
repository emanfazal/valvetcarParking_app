import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/AppTheme/app_colors.dart';
import '../../../../core/AppTheme/text_styles.dart';
import '../../../../core/utils/Helpers/responsive_helpers.dart';
import '../../../../core/widgets/Buttons/primary_button.dart';
import '../../../../core/widgets/Buttons/social_button.dart';
import '../../../../core/widgets/TextFields/custom_textfield.dart';
import '../../../../generated/assets.dart';
import '../Controller/login_controller.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (!didPop) {
          if (Platform.isAndroid) {
            SystemNavigator.pop();
          } else {
            exit(0);
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.09,
                          height: MediaQuery.of(context).size.height * 0.09,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: () {
                              if (Platform.isAndroid) {
                                SystemNavigator.pop();
                              } else {
                                exit(0);
                              }
                            },
                            icon: Image.asset(Assets.iconsCloseIcon),
                            padding: const EdgeInsets.all(3),
                            iconSize: 24,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: TextButton(
                            onPressed: controller.gotoSignup,
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 22, vertical: 10),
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
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),
                  Image.asset(
                    Assets.imagesPrimaryLogo,
                    height: ResponsiveHelper.getResponsiveHeight(context, 80),
                  ),

                  const SizedBox(height: 10),

                  Text("Login", style: AppTextStyles.bodyMediumBold),
                  SizedBox(
                    height: ResponsiveHelper.getResponsiveHeight(context, 10),
                  ),
                  Text("Enter Your Credentials",
                      style: AppTextStyles.subtitle),

                  const SizedBox(height: 20),

                  Obx(() => CustomTextField(
                    hint: "Email",
                    controller: controller.emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    showError: controller.emailError.value,
                    errorMessage: "Email is required",
                  )),

                  Obx(() => CustomTextField(
                    hint: "Password",
                    controller: controller.passCtrl,
                    obscure: controller.isPasswordHidden.value,
                    showError: controller.passError.value,
                    errorMessage: "Password is required",
                    suffixIcon: GestureDetector(
                      onTap: () => controller.isPasswordHidden.value =
                      !controller.isPasswordHidden.value,
                      child: Icon(
                        controller.isPasswordHidden.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                  )),

                  const SizedBox(height: 20),

                  Obx(() => controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : PrimaryButton(
                    text: "Sign In",
                    onPressed: controller.loginUser,
                  )),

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
                        onPressed: controller.gotoForgotPassword,
                        child: const Text(
                          "Forgot",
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
      ),
    );
  }
}
