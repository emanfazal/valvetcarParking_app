import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../AppTheme/AppColors.dart';
import '../../generated/assets.dart';
import '../Controllers/SplashControlelr.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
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
            width: 120,
            height: 120,
          ),
        ),
      ),
    );
  }
}
