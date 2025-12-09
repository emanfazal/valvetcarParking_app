import 'package:elabd_task/Features/ResetPasswordScreen/Bindings/resetpassword_bindings.dart';
import 'package:elabd_task/Features/HomeScreen/Bindings/home_bindngs.dart';
import 'package:elabd_task/Features/Auth/SignIn/Bindings/login_bindings.dart';
import 'package:elabd_task/Features/OnboardingScreen/Bindings/onboarding_bindings.dart';
import 'package:elabd_task/Features/CarSetupScreen/Bindings/setupcar_bindings.dart';
import 'package:elabd_task/Features/Auth/SignUp/Bindings/signup_bindings.dart';
import 'package:elabd_task/Features/ResetPasswordScreen/View/resetpassword_screen.dart';
import 'package:elabd_task/Features/HomeScreen/View/home_screen.dart';
import 'package:elabd_task/Features/Auth/SignIn/View/login_screen.dart';
import 'package:elabd_task/Features/OnboardingScreen/View/OnboardingScreen.dart';
import 'package:elabd_task/Features/CarSetupScreen/View/setupcar_screen.dart';
import 'package:elabd_task/Features/Auth/SignUp/View/signup_screen.dart';
import 'package:get/get.dart';

import '../../Features/SplashScreen/Bindings/splash_bindings.dart';
import '../../Features/SplashScreen/View/SplashScreen.dart';
import '../../Features/Valvet/Bindings/valvet_bindings.dart';
import '../../Features/Valvet/View/RequestedValvetScreen.dart';
import '../../Features/Valvet/View/SearchValvet.dart' show SearchValvetScreen;

class AppPages {
  static const initial = "/splash";
  static const onboarding = "/onboarding";
  static const login = "/login";
  static const forgotPassword = "/forgotPassword";
  static const signup = "/signup";
  static const setupCar = "/setup-car";
  static const home = "/home";
  static const requestedValvet = "/requested-valvet";
  static const searchValvet = "/search-valvet";

  static final routes = [
    GetPage(
      name: initial,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: onboarding,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: login,
      page: () => LoginScreen(),
      binding: LoginBindings(),
    ),
    GetPage(
      name: forgotPassword,
      page: () => ResetPasswordScreen(),
      binding: ForgotPasswordBindings(),
    ),
    GetPage(
      name: signup,
      page: () => SignupScreen(),
      binding: SignupBindings(),
    ),
    GetPage(
      name: setupCar,
      page: () => SetupCarScreen(),
      binding: SetupCarBindings(),
    ),
    GetPage(
      name: home,
      page: () => HomeScreen(),
      binding: HomeBindings(),
    ),
    GetPage(
      name: searchValvet,
      page: () => const SearchValvetScreen(),
      binding: ValetBinding(),
    ),
    GetPage(
      name: requestedValvet,
      page: () => const RequestedValvetScreen(),
      binding: ValetBinding(),
    ),
  ];
}
