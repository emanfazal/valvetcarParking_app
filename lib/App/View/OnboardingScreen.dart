import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../generated/assets.dart';
import '../Components/CustomWidgets/OnBoardingComponents/OnboardingBottomContent.dart';
import '../Components/CustomWidgets/OnBoardingComponents/OnboardingTopMokeup.dart';
import '../Controllers/OnboardingController.dart';


class OnboardingView extends StatelessWidget {
  final PageController pageController = PageController();

  final List<String> images = [
   Assets.imagesOnboarding1,
    Assets.imagesOnboarding2,
    Assets.imagesOnboarding3
  ];

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.put(OnboardingController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 6,
              child: PageView.builder(
                controller: pageController,
                onPageChanged: controller.onPageChanged,
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return OnboardingTopMockup(imagePath: images[index]);
                },
              ),
            ),

            Expanded(
              flex: 8,
              child: Obx(() {
                return OnboardingBottomContent(
                  currentPage: controller.currentPage.value,
                  totalPages: images.length,
                  onNext: () => controller.nextPage(pageController),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
