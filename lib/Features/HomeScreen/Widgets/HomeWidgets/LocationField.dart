import 'package:flutter/material.dart';
import '../../../../core/utils/Helpers/responsive_helpers.dart';
import '../../../../generated/assets.dart';

class LocationField extends StatelessWidget {
  final String value;
  final VoidCallback onTap;

  const LocationField({
    super.key,
    required this.value,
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
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Image.asset(Assets.iconsGpsFix,
                width: ResponsiveHelper.getResponsiveWidth(context, 18)),
            SizedBox(width: ResponsiveHelper.getResponsiveWidth(context, 10)),
            Expanded(
              child: Text(
                value,
                style: TextStyle(
                    fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14)),
              ),
            ),
            const Icon(Icons.search),
          ],
        ),
      ),
    );
  }
}
