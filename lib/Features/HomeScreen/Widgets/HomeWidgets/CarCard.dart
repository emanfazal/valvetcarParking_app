import 'package:flutter/material.dart';
import '../../../../core/AppTheme/app_colors.dart';
import '../../../../core/AppTheme/text_styles.dart';
import '../../../../core/utils/Helpers/responsive_helpers.dart';
import '../../../../generated/assets.dart';


class CarCard extends StatelessWidget {
  final String image;
  final String name;
  final String plate;
  final String color;
  final bool isSelected;
  final VoidCallback onTap;

  const CarCard({
    super.key,
    required this.image,
    required this.name,
    required this.plate,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = ResponsiveHelper.getScreenWidth(context);
    double cardWidth;

    // Responsive width logic
    if (screenWidth < 400) {
      cardWidth = screenWidth * 0.65;
    } else if (screenWidth < 800) {
      cardWidth = screenWidth * 0.45;
    } else {
      cardWidth = screenWidth * 0.28;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: cardWidth,
        padding: EdgeInsets.all(ResponsiveHelper.getResponsiveWidth(context, 10)),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.08) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                Assets.imagesCar,
                width: ResponsiveHelper.getResponsiveWidth(context, 74),
                height: ResponsiveHelper.getResponsiveHeight(context, 74),
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: ResponsiveHelper.getResponsiveWidth(context, 10)),

            // Text details
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTextStyles.text14black.copyWith(
                      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: ResponsiveHelper.getResponsiveHeight(context, 2)),
                  Text(
                    plate,
                    style: AppTextStyles.subtitle.copyWith(
                      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 13),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    color,
                    style: AppTextStyles.subtitle.copyWith(
                      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 13),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // Arrow indicator if selected
            if (isSelected)
              Padding(
                padding: EdgeInsets.only(
                    right: ResponsiveHelper.getResponsiveWidth(context, 8)),
                child: CircleAvatar(
                  radius: ResponsiveHelper.getResponsiveWidth(context, 14),
                  backgroundColor: AppColors.primary,
                  child: Icon(
                    Icons.arrow_forward,
                    size: ResponsiveHelper.getResponsiveWidth(context, 14),
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
