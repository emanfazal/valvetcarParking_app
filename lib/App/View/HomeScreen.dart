import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:free_map/free_map.dart';

import '../../generated/assets.dart';
import '../AppTheme/AppColors.dart';
import '../Components/CustomWidgets/HomeWidgets/CarCard.dart';
import '../Components/CustomWidgets/HomeWidgets/LocationField.dart';
import '../Components/CustomWidgets/HomeWidgets/TimePicker.dart';
import '../Components/CustomWidgets/HomeWidgets/DatePicker.dart';
import '../Components/CustomWidgets/Buttons/PrimaryButton.dart';
import '../Controllers/HomeController.dart';
import '../Controllers/ValvetControlelr.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => Stack(
        children: [

          _map(),


          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _circleIcon(Assets.iconsList),
                _circleIcon(Assets.iconsBellSimple),
              ],
            ),
          ),

          Positioned(
            top: 330,
            right: 20,
            child: GestureDetector(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      spreadRadius: 1,
                      blurRadius: 8,
                    )
                  ],
                ),
                child: Image.asset(Assets.iconsNavigationArrow),
              ),
            ),
          ),


          _bottomSheet(context),
        ],
      )),
    );
  }


  Widget _map() {
    return FmMap(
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
          height: 250,
          width: 250,
          point: controller.currentPos.value ?? controller.initialPos,
          child: Image.asset(Assets.iconsMarker,),
        ),
      ],

      polylineOptions: const FmPolylineOptions(
        strokeWidth: 3,
        color: Colors.blue,
      ),
    );
  }


  Widget _circleIcon(String assetPath) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: Image.asset(
        assetPath,
        height: 26,
        width: 26,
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Select Your Car",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),

            SizedBox(
              height: 110,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.cars.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, index) {
                  final car = controller.cars[index];
                  return Obx(() => CarCard(
                    image: car["image"],
                    name: car["name"],
                    plate: car["plate"],
                    color: car["color"],
                    isSelected: controller.selectedCar.value == index,
                    onTap: () => controller.selectCar(index),
                  ));
                },
              ),
            ),

            const SizedBox(height: 18),

            const Text("Select Drop Off Location",
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),

            LocationField(
              value: controller.selectedLocation.value,
              onTap: controller.openLocationPicker,
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: TimePickerField(
                    time: controller.selectedTime.value.format(context),
                    onTap: () => controller.pickTime(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DatePickerField(
                    date: controller.formattedDate,
                    onTap: () => controller.pickDate(context),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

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

// Widget buildCustomMarker() {
//   return Stack(
//     alignment: Alignment.center,
//     children: [
//
//       Container(
//         width: 40,
//         height: 40,
//         decoration: BoxDecoration(
//           color: AppColors.primary.withOpacity(0.12),
//           shape: BoxShape.circle,
//         ),
//       ),
//       Container(
//         width: 40,
//         height: 40,
//         decoration: BoxDecoration(
//           color: AppColors.primary.withOpacity(0.16),
//           shape: BoxShape.circle,
//         ),
//       ),
//       Container(
//         width: 16,
//         height: 6,
//         decoration: BoxDecoration(
//           color: AppColors.primary.withOpacity(0.22),
//           shape: BoxShape.circle,
//         ),
//       ),
//
//       /// --- ACTUAL MARKER: TOP CIRCLE + STICK + BOTTOM CIRCLE ---
//       Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           /// TOP CIRCLE
//           Container(
//             width: 20,
//             height: 20,
//             decoration: const BoxDecoration(
//               color: AppColors.primary,
//               shape: BoxShape.circle,
//             ),
//           ),
//
//           /// VERTICAL LINE
//           Container(
//             width: 4,
//             height: 22,
//             decoration: BoxDecoration(
//               color: AppColors.primary,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//
//           /// BOTTOM CIRCLE
//           Container(
//             width: 28,
//             height: 28,
//             decoration: const BoxDecoration(
//               color: AppColors.primary,
//               shape: BoxShape.circle,
//             ),
//           ),
//         ],
//       ),
//     ],
//   );
// }

