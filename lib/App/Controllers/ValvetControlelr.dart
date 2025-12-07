import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:free_map/free_map.dart';

class ValetController extends GetxController {
  // Progress for searching animation
  var progress = 0.0.obs;
  Timer? _timer;

  /// MAP CONTROLLER
  late final MapController mapController;

  /// Initial position (use your real location or from HomeController)
  final LatLng initialPos = const LatLng(33.6844, 73.0479);

  /// Reactive marker position
  var currentPos = const LatLng(33.6844, 73.0479).obs;

  @override
  void onInit() {
    mapController = MapController();
    super.onInit();
  }

  /// ---------------------------
  /// REAL MAP WIDGET (replaces grey container)
  /// ---------------------------
  Widget get mapBackground {
    return Obx(
          () => FmMap(
        mapController: mapController,

        mapOptions: MapOptions(
          minZoom: 5,
          maxZoom: 18,
          initialZoom: 15,
          initialCenter: currentPos.value,
          onTap: (latlng, point) {
            currentPos.value = latlng as LatLng; // Update position when tapping map
          },
        ),

        markers: [
          Marker(
            point: currentPos.value,
            child: _buildMarker(),
          ),
        ],

        // Optional route line settings
        polylineOptions: const FmPolylineOptions(
          strokeWidth: 3,
          color: Colors.blue,
        ),
      ),
    );
  }

  /// CUSTOM MARKER (same dot and shadow style)
  Widget _buildMarker() {
    return Column(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: const BoxDecoration(
            color: Colors.deepPurple,
            shape: BoxShape.circle,
          ),
        ),
        Container(
          width: 30,
          height: 10,
          decoration: BoxDecoration(
            color: Colors.deepPurple.withOpacity(0.25),
            borderRadius: BorderRadius.circular(20),
          ),
        )
      ],
    );
  }

  /// ---------------------------
  /// Fake valet list (replace with API)
  /// ---------------------------
  List<Map<String, dynamic>> valets = [
    {
      "image": "assets/images/valet1.png",
      "name": "Rao",
      "rating": "4.0",
      "role": "Platinum Valet",
      "time": "4 min",
      "km": "1.8 km",
      "price": "50.00"
    },
    {
      "image": "assets/images/valet2.png",
      "name": "Rao",
      "rating": "4.0",
      "role": "Platinum Valet",
      "time": "4 min",
      "km": "1.8 km",
      "price": "50.00"
    }, {
      "image": "assets/images/valet2.png",
      "name": "Rao",
      "rating": "4.0",
      "role": "Platinum Valet",
      "time": "4 min",
      "km": "1.8 km",
      "price": "50.00"
    },
  ];


  void startSearching() {
    progress.value = 0.0;

    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      progress.value += 0.02;

      if (progress.value >= 1.0) {
        timer.cancel();
        Get.offNamed("/requested-valvet");
      }
    });
  }

  /// ---------------------------
  /// Cancel → go back to home
  /// ---------------------------
  void cancelRequest() {
    _timer?.cancel();
    Get.offAllNamed("/home");
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
