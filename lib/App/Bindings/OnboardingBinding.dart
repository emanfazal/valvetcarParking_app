import 'package:get/get.dart';

import '../Controllers/OnboardingController.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(OnboardingController());
  }
}
