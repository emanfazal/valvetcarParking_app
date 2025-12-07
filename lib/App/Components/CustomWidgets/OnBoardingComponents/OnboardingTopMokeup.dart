import 'package:flutter/material.dart';

class OnboardingTopMockup extends StatelessWidget {
  final String imagePath;

  const OnboardingTopMockup({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF3F3F3),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(50),
          bottomRight: Radius.circular(50),
        ),
      ),
      child: Center(
        child: Image.asset(
          imagePath,
          width: 260,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}



class CurvedTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double curveDepth = 40; // Height of the outward bump

    Path path = Path();

    path.moveTo(0, 0);

    path.quadraticBezierTo(
      size.width / 2,        // control point X
      curveDepth * 2,        // control point Y (go downward to create outward curve)
      size.width,            // end point X
      0,                     // end point Y
    );

    path.lineTo(size.width, size.height);

    path.lineTo(0, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

