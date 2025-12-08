import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/Helpers/responsive_helpers.dart';
import '../../../generated/assets.dart';
import '../Controller/splash_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF7635FF), // Darker purple (top)
              Color(0xFF8A46FF), // Lighter purple (middle)
              Color(0xFFA355FF), // Slight fade (bottom)
            ],
          ),
        ),
        child: Center(
          child: Image.asset(
            Assets.imagesLogo,
            width: ResponsiveHelper.getResponsiveWidth(context, 120), // Responsive width
            height: ResponsiveHelper.getResponsiveHeight(context, 120), // Responsive height
          ),
        ),
      ),
    );
  }
}
