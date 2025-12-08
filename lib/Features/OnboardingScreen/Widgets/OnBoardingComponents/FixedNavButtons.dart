import 'package:flutter/material.dart';
import '../../../../core/AppTheme/app_colors.dart';
import '../../../../core/utils/Helpers/responsive_helpers.dart';
import 'onBoardingIndicator.dart';

class FixedBody extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback onNext;

  const FixedBody({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Show "Get Started" button only on the last page
          if (currentPage == totalPages - 1)
            SizedBox(
              width: ResponsiveHelper.getResponsiveWidth(context, 420),  // Fixed width responsive
              height: ResponsiveHelper.getResponsiveHeight(context, 60), // Responsive height
              child: ElevatedButton(
                onPressed: onNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary, // Purple color
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                  elevation: 3,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "Get Started",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            )
          else
          // Page Indicator for pages except the last page
            Row(
              children: [
                const SizedBox(width: 56),  // Space at the start

                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      totalPages,
                          (index) => DotIndicator(isActive: currentPage == index), // Show dot indicator
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: onNext,  // Action for next page
                    child: Container(
                      width: ResponsiveHelper.getResponsiveWidth(context, 56),  // Fixed width responsive
                      height: ResponsiveHelper.getResponsiveHeight(context, 60), //
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_forward, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
