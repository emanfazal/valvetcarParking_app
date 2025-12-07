import 'package:get/get.dart';

import '../Controllers/HomeController.dart';


class HomeBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
