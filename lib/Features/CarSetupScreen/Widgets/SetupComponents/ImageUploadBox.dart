import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import '../../../../core/AppTheme/app_colors.dart';


class ImageUploadBox extends StatelessWidget {
  final VoidCallback onTap;
  final String? imagePath;

  const ImageUploadBox({
    super.key,
    required this.onTap,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DottedBorder(
        borderType: BorderType.RRect,
        radius: const Radius.circular(24),
        color: AppColors.primary,
        dashPattern: const [8, 6],
        strokeWidth: 2,
        padding: const EdgeInsets.all(10),

        child: Container(
          width: double.infinity,
          height: 170,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.10),
            borderRadius: BorderRadius.circular(24),
          ),

          child: imagePath == null
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.image,
                  color: AppColors.primary, size: 34),
              const SizedBox(height: 10),
              Text(
                "Upload Car Image",
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          )
              : ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.file(
              File(imagePath!),
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
        ),
      )

      ,
    );
  }
}
