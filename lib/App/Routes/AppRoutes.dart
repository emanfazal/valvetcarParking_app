import 'package:elabd_task/App/Bindings/ForgotPasswordBindings.dart';
import 'package:elabd_task/App/Bindings/HomeBinding.dart';
import 'package:elabd_task/App/Bindings/LoginBindings.dart';
import 'package:elabd_task/App/Bindings/OnboardingBinding.dart';
import 'package:elabd_task/App/Bindings/SetupCarBinding.dart';
import 'package:elabd_task/App/Bindings/SignupBinding.dart';
import 'package:elabd_task/App/View/ForgotPasswordScreen.dart';
import 'package:elabd_task/App/View/HomeScreen.dart';
import 'package:elabd_task/App/View/LoginScreen.dart';
import 'package:elabd_task/App/View/OnboardingScreen.dart';
import 'package:elabd_task/App/View/SetupCarScreen.dart';
import 'package:elabd_task/App/View/SignupScreen.dart';
import 'package:get/get.dart';

import '../Bindings/SplahBinding.dart';
import '../Bindings/ValvetBinding.dart';
import '../View/RequestedValvetScreen.dart';
import '../View/SearchValvet.dart';
import '../View/SplashScreen.dart';


class AppPages {
  static const initial = "/splash";
  static const onboarding="/onboarding";
  static const login="/login";
  static const forgotPassword="/forgotPassword";
  static const Signup="/signup";
  static const SetupCar="/SetupCar";
  static const home="/home";
  static const requested_valvet="/requested-valvet";
  static const search_valvet="/search-valvet";


  static final routes = [
    GetPage(
      name: "/splash",
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: "/onboarding",
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),  GetPage(
      name: "/login",
      page: () => LoginScreen(),
      binding: LoginBindings(),
    ),
 GetPage(
      name: "/forgotPassword",
      page: () => ForgotPasswordScreen(),
      binding: ForgotPasswordBindings(),
    ),
 GetPage(
      name: "/signup",
      page: () => SignupScreen(),
      binding: SignupBindings(),
    ),
    GetPage(
      name: "/SetupCar",
      page: () => SetupCarScreen(),
      binding: SetupCarBindings(),
    ), GetPage(
      name: "/home",
      page: () => HomeScreen(),
      binding: HomeBindings(),
    ),
    GetPage(
      name: "/search-valvet",
      page: () => const SearchValvetScreen(),
      binding: ValetBinding(),
    ),

    GetPage(
      name: "/requested-valvet",
      page: () => const RequestedValvetScreen(),
      binding: ValetBinding(),
    ),
  ];
}
