import 'package:flutter/material.dart';

import '../../../AppTheme/AppColors.dart';

Widget buildCustomMarker() {
  return Column(
    children: [
      Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
      ),
      Container(
        width: 30,
        height: 10,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
        ),
      )
    ],
  );
}
