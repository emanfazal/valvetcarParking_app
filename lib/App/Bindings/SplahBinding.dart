import 'package:get/get.dart';
import '../Controllers/SplashControlelr.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
