import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/AppTheme/app_colors.dart';
import '../../../../core/utils/Helpers/responsive_helpers.dart';


class LocationPickerSheet extends StatelessWidget {
  final Function(String) onSelected;

  const LocationPickerSheet({super.key, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: Get.height * 0.85,
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.getResponsiveWidth(context, 20),
        vertical: ResponsiveHelper.getResponsiveHeight(context, 20),
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Select Drop Off Location",
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 18),
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.close),
              ),
            ],
          ),

          SizedBox(height: ResponsiveHelper.getResponsiveHeight(context, 16)),

          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.getResponsiveWidth(context, 14),
              vertical: ResponsiveHelper.getResponsiveHeight(context, 12),
            ),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.location_on_outlined,
                    color: AppColors.primary,
                    size: ResponsiveHelper.getResponsiveWidth(context, 22)),
                SizedBox(width: ResponsiveHelper.getResponsiveWidth(context, 10)),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Pakistan, Islamabad",
                      hintStyle: TextStyle(color: Colors.black54),
                    ),
                  ),
                ),
                Icon(Icons.search,
                    size: ResponsiveHelper.getResponsiveWidth(context, 20)),
              ],
            ),
          ),

          SizedBox(height: ResponsiveHelper.getResponsiveHeight(context, 25)),

          /// ---------- RESULT TITLE ----------
          Text(
            "Result",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
            ),
          ),
          SizedBox(height: ResponsiveHelper.getResponsiveHeight(context, 10)),

          /// ---------- RESULT LIST ----------
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _resultItem(
                    context,
                    title: "Islamabad International Airport",
                    subtitle: "New Islamabad Airport Road",
                    distance: "20.4 km",
                    onTap: () => onSelected("Islamabad Airport"),
                  ),
                  _resultItem(
                    context,
                    title: "Rawalpindi City Terminal",
                    subtitle: "Faizabad Road",
                    distance: "15.2 km",
                    onTap: () => onSelected("Rawalpindi Terminal"),
                  ),
                  _resultItem(
                    context,
                    title: "Centaurus Mall",
                    subtitle: "Blue Area, Islamabad",
                    distance: "8.6 km",
                    onTap: () => onSelected("Centaurus Mall"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------- SINGLE RESULT ITEM ----------
  Widget _resultItem(
      BuildContext context, {
        required String title,
        required String subtitle,
        required String distance,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity, // ✅ full width of sheet
        margin: EdgeInsets.only(
          bottom: ResponsiveHelper.getResponsiveHeight(context, 16),
        ),
        padding: EdgeInsets.symmetric(
          vertical: ResponsiveHelper.getResponsiveHeight(context, 6),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Left side (icon + text)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.location_on,
                  color: AppColors.primary,
                  size: ResponsiveHelper.getResponsiveWidth(context, 26),
                ),
                SizedBox(width: ResponsiveHelper.getResponsiveWidth(context, 10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize:
                        ResponsiveHelper.getResponsiveFontSize(context, 14),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize:
                        ResponsiveHelper.getResponsiveFontSize(context, 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            /// Right side (distance)
            Text(
              distance,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize:
                ResponsiveHelper.getResponsiveFontSize(context, 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
