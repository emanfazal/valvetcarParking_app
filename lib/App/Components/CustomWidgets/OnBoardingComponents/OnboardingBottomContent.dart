import 'package:flutter/material.dart';
import '../../../AppTheme/AppColors.dart';
import '../../../AppTheme/TextStyles.dart';
import 'OnboardingTopMokeup.dart';
import 'onBoardingIndicator.dart';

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

            // TITLE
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

            // DESCRIPTION
            Text(
              "Quickly find available spaces designed specifically for your car. "
                  "Say goodbye to endless searching and park with ease!",
              style: AppTextStyles.bodyMedium,
            ),

            const Spacer(),


            if (currentPage == totalPages - 1)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    elevation: 3,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      /// Invisible icon to keep the row symmetric
                      const Opacity(
                        opacity: 0,
                        child: Icon(Icons.arrow_forward),
                      ),

                      /// Centered Text
                      const Text(
                        "Get Started",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      /// Visible arrow on right side
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.arrow_forward, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              )


            else

              Row(
                children: [

                  // LEFT SPACER TO BALANCE BUTTON
                  const SizedBox(width: 56),

                  // CENTERED INDICATORS
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        totalPages,
                            (index) => DotIndicator(isActive: currentPage == index),
                      ),
                    ),
                  ),

                  // NEXT BUTTON
                  GestureDetector(
                    onTap: onNext,
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_forward, color: Colors.white),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
