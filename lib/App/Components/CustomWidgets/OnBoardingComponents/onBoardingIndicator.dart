import 'package:flutter/material.dart';
import '../../../AppTheme/AppColors.dart';

class DotIndicator extends StatelessWidget {
  final bool isActive;

  const DotIndicator({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 22 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.grey[400],
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
