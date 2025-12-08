import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/AppTheme/app_colors.dart';
import '../../Controller/valvet_controller.dart';


class SearchProgress extends GetView<ValetController> {
  const SearchProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Looking for Valet....",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 25),

          Obx(() => LinearProgressIndicator(
            value: controller.progress.value,
            minHeight: 4,
            color: AppColors.primary,
            backgroundColor: Colors.grey.shade300,
          )),

          const SizedBox(height: 8),
          const Text("Wait a Sec",
              style: TextStyle(fontSize: 12, color: Colors.grey)),

          const SizedBox(height: 22),

          GestureDetector(
            onTap: controller.cancelRequest,
            child: Container(
              height: 55,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(100),
              ),
              alignment: Alignment.center,
              child: const Text(
                "Cancel Request",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
