import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:free_map/free_map.dart';

import '../Components/CustomWidgets/HomeWidgets/LocationPickerSheet.dart';

class HomeController extends GetxController {
  late final MapController mapController;

  RxBool isLoading = false.obs;

  Rx<LatLng?> currentPos = Rx<LatLng?>(null);

  final initialPos = const LatLng(33.6844, 73.0479);

  RxString selectedLocation = "Pakistan, Islamabad".obs;

  Rx<TimeOfDay> selectedTime = TimeOfDay.now().obs;
  Rx<DateTime> selectedDate = DateTime.now().obs;

  List<Map<String, dynamic>> cars = [
    {
      "image": "assets/car1.jpg",
      "name": "Honda Civic",
      "plate": "Wv-756",
      "color": "Black",
    },
    {
      "image": "assets/car2.jpg",
      "name": "Honda Civic",
      "plate": "Wv-756",
      "color": "Black",
    }
  ];

  RxInt selectedCar = 0.obs;

  @override
  void onInit() {
    mapController = MapController();
    super.onInit();
  }

  void selectCar(int i) => selectedCar.value = i;

  String get formattedDate =>
      "${selectedDate.value.day}/${selectedDate.value.month}/${selectedDate.value.year}";

  void onMapTap(LatLng pos) async {
    isLoading.value = true;

    final data = await FmService().getAddress(lat: pos.latitude, lng: pos.longitude);

    selectedLocation.value = data?.displayName ?? "Unknown";
    currentPos.value = pos;

    isLoading.value = false;
  }

  void openSearchSheet() {
    // TODO: Add full screen location search like Uber
  }
  void openLocationPicker() {
    Get.bottomSheet(
      LocationPickerSheet(
        onSelected: (place) {

          Get.back();
        },
      ),
      isScrollControlled: true,
    );
  }
  void pickTime(BuildContext context) async {
    final t = await showTimePicker(
      context: context,
      initialTime: selectedTime.value,
    );
    if (t != null) selectedTime.value = t;
  }

  void pickDate(BuildContext context) async {
    final d = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (d != null) selectedDate.value = d;
  }

  void bookValet() {
    Get.snackbar("Success", "Valet booked successfully!");
  }
}




extension on FmData? {
  get displayName => null;
}
