import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Components/CustomWidgets/ValvetWidgets/RequestedValvet.dart';
import '../Controllers/ValvetControlelr.dart';


class RequestedValvetScreen extends GetView<ValetController> {
  const RequestedValvetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Positioned.fill(child: controller.mapBackground),

          Positioned.fill(
            top: 50,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.valets.length,
              itemBuilder: (_, i) {
                return ValetCard(data: controller.valets[i]);
              },
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                        "Nunc vulputate libero et velit.",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 15),

                  GestureDetector(
                    onTap: controller.cancelRequest,
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        "Cancel Request",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
