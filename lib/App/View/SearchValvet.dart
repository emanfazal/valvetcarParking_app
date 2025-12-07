import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Components/CustomWidgets/ValvetWidgets/SearchProgress.dart';
import '../Controllers/ValvetControlelr.dart';


class SearchValvetScreen extends GetView<ValetController> {
  const SearchValvetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// Background map from controller
          Positioned.fill(child: controller.mapBackground),

          /// Bottom sheet progress UI
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: const SearchProgress(),
          ),
        ],
      ),
    );
  }
}
