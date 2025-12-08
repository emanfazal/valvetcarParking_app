import 'package:flutter/material.dart';

import '../../../../core/AppTheme/app_colors.dart';
import '../../../../core/AppTheme/text_styles.dart';





class SwipeableBody extends StatelessWidget {
  final PageController pageController;
  final List<String> images;
  final Function onPageChanged;

  const SwipeableBody({
    super.key,
    required this.pageController,
    required this.images,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 8,
      child: PageView.builder(
        controller: pageController,
        onPageChanged: (index) => onPageChanged(index),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              // Top content (Image part)
              Expanded(
                flex: 6,
                child: OnboardingTopMockup(
                  imagePath: images[index],
                ),
              ),
              // Bottom content (Text, button part)
              Expanded(
                flex: 6,
                child: OnboardingBottomContent(
                  currentPage: index,
                  totalPages: images.length,
                  onNext: () => onPageChanged(index + 1), // For the "Next" functionality
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}


class OnboardingBottomContent extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback onNext;

  const OnboardingBottomContent({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CurvedTopClipper(),
      child: Container(
        height: 420,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 52),
        decoration: const BoxDecoration(color: Colors.white),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                const Icon(Icons.directions_car, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  "Car Parking",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              "Quickly find available spaces designed specifically for your car. "
                  "Say goodbye to endless searching and park with ease!",
              style: AppTextStyles.bodyMedium,
            ),


          ],
        ),
      ),
    );
  }
}

class OnboardingTopMockup extends StatelessWidget {
  final String imagePath;

  const OnboardingTopMockup({super.key, required this.imagePath});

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
    double curveDepth = 40;

    Path path = Path();

    path.moveTo(0, 0);

    path.quadraticBezierTo(
      size.width / 2,
      curveDepth * 2,
      size.width,
      0,
    );

    path.lineTo(size.width, size.height);

    path.lineTo(0, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

