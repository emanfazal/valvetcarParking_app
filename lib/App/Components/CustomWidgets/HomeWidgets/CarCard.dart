import 'package:elabd_task/App/AppTheme/TextStyles.dart';
import 'package:flutter/material.dart';
import '../../../../generated/assets.dart';
import '../../../AppTheme/AppColors.dart';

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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 225,

        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.08) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1.5,
          ),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(
                 Radius.circular(15)
                ),
                child: Image.asset(
                  Assets.imagesCar,
                  width: 74,
                  height: 77,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style:AppTextStyles.text14black,),
                  Text(
                    plate,
                    style:AppTextStyles.subtitle,
                  ),
                  Text(
                    color,
                   style:AppTextStyles.subtitle,
                  ),
                ],
              ),
            ),

            if (isSelected)
              Container(
                margin: const EdgeInsets.only(right: 10),
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: AppColors.primary,
                  child: const Icon(
                    Icons.arrow_forward,
                    size: 14,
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
