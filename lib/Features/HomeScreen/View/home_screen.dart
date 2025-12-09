import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:free_map/free_map.dart';

import '../../../core/utils/Helpers/responsive_helpers.dart';
import '../../../core/widgets/Buttons/primary_button.dart';
import '../../../generated/assets.dart';
import '../../Valvet/Controller/valvet_controller.dart';
import '../Controller/home_controller.dart';
import '../Widgets/HomeWidgets/CarCard.dart';
import '../Widgets/HomeWidgets/DatePicker.dart';
import '../Widgets/HomeWidgets/LocationField.dart';
import '../Widgets/HomeWidgets/TimePicker.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        // ✅ Instantly close app on back press
        if (!didPop) {
          if (Platform.isAndroid) {
            SystemNavigator.pop();
          } else {
            exit(0);
          }
        }
      },
      child: Scaffold(
        body: Stack(
          clipBehavior: Clip.none,
          children: [
            SizedBox.expand(
              child: Obx(
                    () => FmMap(
                  mapController: controller.mapController,
                  mapOptions: MapOptions(
                    minZoom: 5,
                    maxZoom: 18,
                    initialZoom: 15,
                    initialCenter: controller.initialPos,
                    onTap: (pos, point) => controller.onMapTap(point),
                  ),
                  markers: [
                    Marker(
                      height:
                      ResponsiveHelper.getResponsiveHeight(context, 250),
                      width:
                      ResponsiveHelper.getResponsiveWidth(context, 250),
                      point: controller.currentPos.value ??
                          controller.initialPos,
                      child: Image.asset(Assets.iconsMarker),
                    ),
                  ],
                  polylineOptions: const FmPolylineOptions(
                    strokeWidth: 3,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),

            Positioned(
              top: ResponsiveHelper.getResponsiveHeight(context, 40),
              left: ResponsiveHelper.getResponsiveWidth(context, 20),
              right: ResponsiveHelper.getResponsiveWidth(context, 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _circleIcon(context, Assets.iconsList),
                  _circleIcon(context, Assets.iconsBellSimple),
                ],
              ),
            ),

            Positioned(
              top: MediaQuery.of(context).size.height * 0.40,
              right: ResponsiveHelper.getResponsiveWidth(context, 20),
              child: IgnorePointer(
                ignoring: false,
                child: Container(
                  padding: EdgeInsets.all(
                      ResponsiveHelper.getResponsiveWidth(context, 10)),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    Assets.iconsNavigationArrow,
                    width: ResponsiveHelper.getResponsiveWidth(context, 30),
                    height: ResponsiveHelper.getResponsiveHeight(context, 30),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            _bottomSheet(context),
          ],
        ),
      ),
    );
  }

  Widget _circleIcon(BuildContext context, String assetPath) {
    return Container(
      padding: EdgeInsets.all(ResponsiveHelper.getResponsiveWidth(context, 12)),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: Image.asset(
        assetPath,
        height: ResponsiveHelper.getResponsiveHeight(context, 26),
        width: ResponsiveHelper.getResponsiveWidth(context, 26),
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _bottomSheet(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.getResponsiveWidth(context, 20),
          vertical: ResponsiveHelper.getResponsiveHeight(context, 20),
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select Your Car",
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 15),
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveHeight(context, 10)),
            SizedBox(
              height: ResponsiveHelper.getResponsiveHeight(context, 110),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.cars.length,
                separatorBuilder: (_, __) =>
                    SizedBox(width: ResponsiveHelper.getResponsiveWidth(context, 12)),
                itemBuilder: (_, index) {
                  final car = controller.cars[index];
                  return Obx(
                        () => CarCard(
                      image: car["image"],
                      name: car["name"],
                      plate: car["plate"],
                      color: car["color"],
                      isSelected: controller.selectedCar.value == index,
                      onTap: () => controller.selectCar(index),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveHeight(context, 18)),
            Text(
              "Select Drop Off Location",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 15),
              ),
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveHeight(context, 8)),
            LocationField(
              value: controller.selectedLocation.value,
              onTap: controller.openLocationPicker,
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveHeight(context, 20)),
            Row(
              children: [
                Expanded(
                  child: TimePickerField(
                    time: controller.selectedTime.value.format(context),
                    onTap: () => controller.pickTime(context),
                  ),
                ),
                SizedBox(width: ResponsiveHelper.getResponsiveWidth(context, 12)),
                Expanded(
                  child: DatePickerField(
                    date: controller.formattedDate,
                    onTap: () => controller.pickDate(context),
                  ),
                ),
              ],
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveHeight(context, 20)),
            PrimaryButton(
              text: "Find Valet",
              onPressed: () {
                final c = Get.put(ValetController());
                c.startSearching();
                Get.toNamed("/search-valvet");
              },
            ),
          ],
        ),
      ),
    );
  }
}
