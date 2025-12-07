import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../AppTheme/AppColors.dart';

class LocationPickerSheet extends StatelessWidget {
  final Function(String) onSelected;

  const LocationPickerSheet({super.key, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.85,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Select Drop Off Location",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600)),
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.close),
              )
            ],
          ),

          const SizedBox(height: 16),

          /// SEARCH INPUT
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.location_on_outlined,
                    color: AppColors.primary),
                const SizedBox(width: 10),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Pakistan, Islamabad",
                    ),
                  ),
                ),
                const Icon(Icons.search)
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text("Result",
              style:
              TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),

          /// SAMPLE RESULT ITEM
          _resultItem(
            title: "Islamabad International Airport",
            subtitle: "New Islamabad Airport Road",
            distance: "20.4 km",
            onTap: () => onSelected("Islamabad Airport"),
          ),

          _resultItem(
            title: "Islamabad International Airport",
            subtitle: "New Islamabad Airport Road",
            distance: "20.4 km",
            onTap: () => onSelected("Islamabad Airport"),
          ),
        ],
      ),
    );
  }

  Widget _resultItem({
    required String title,
    required String subtitle,
    required String distance,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(children: [
              Icon(Icons.location_on,
                  color: AppColors.primary, size: 26),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style:
                      const TextStyle(fontWeight: FontWeight.w600)),
                  Text(subtitle, style: const TextStyle(fontSize: 12)),
                ],
              ),
            ]),
            Text(distance,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
