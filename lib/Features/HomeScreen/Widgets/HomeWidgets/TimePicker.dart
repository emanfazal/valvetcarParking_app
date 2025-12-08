import 'package:flutter/material.dart';

import '../../../../core/AppTheme/app_colors.dart';
import '../../../../core/utils/Helpers/responsive_helpers.dart';


class TimePickerField extends StatelessWidget {
  final String time;
  final VoidCallback onTap;

  const TimePickerField({
    super.key,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.getResponsiveWidth(context, 14),
          vertical: ResponsiveHelper.getResponsiveHeight(context, 14),
        ),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.primary, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              time,
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
                color: AppColors.textDark,
                fontWeight: FontWeight.w500,
              ),
            ),
            Icon(
              Icons.access_time,
              color: AppColors.textDark,
              size: ResponsiveHelper.getResponsiveWidth(context, 22),
            ),
          ],
        ),
      ),
    );
  }
}
