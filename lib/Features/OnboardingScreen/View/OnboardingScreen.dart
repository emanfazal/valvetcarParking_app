import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../Controller/onboarding_controller.dart';
import '../../../generated/assets.dart';
import '../Widgets/OnBoardingComponents/FixedNavButtons.dart';
import '../Widgets/OnBoardingComponents/swipeable_body.dart';  // Ensure to import your assets

class OnboardingView extends StatelessWidget {
  final PageController pageController = PageController();
  final List<String> images = [
    Assets.imagesOnboarding1,
    Assets.imagesOnboarding2,
    Assets.imagesOnboarding3,
  ];

  OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.put(OnboardingController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SwipeableBody(
              pageController: pageController,
              images: images,
              onPageChanged: controller.onPageChanged,  // Pass onPageChanged here
            ),

            Obx(() {
              return FixedBody(
                currentPage: controller.currentPage.value,
                totalPages: images.length,
                onNext: () => controller.nextPage(pageController),
              );
            }),
          ],
        ),
      ),
    );
  }
}
