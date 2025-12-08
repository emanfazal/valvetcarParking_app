import 'package:flutter/material.dart';

import '../../AppTheme/app_colors.dart';
import '../../utils/Helpers/responsive_helpers.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:MediaQuery.of(context).size.height * 0.6,  // Fixed width responsive
      height: ResponsiveHelper.getResponsiveHeight(context, 60), // Fixed height responsive
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16), // Adjust text size for responsiveness
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
