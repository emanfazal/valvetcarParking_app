import 'package:flutter/material.dart';

class OnboardingTopImage extends StatelessWidget {
  final String image;

  const OnboardingTopImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Image.asset(
        image,
        height: 350,
        fit: BoxFit.cover,
      ),
    );
  }
}
