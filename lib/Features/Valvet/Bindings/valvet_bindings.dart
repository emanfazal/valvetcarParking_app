import 'package:get/get.dart';

import '../Controller/valvet_controller.dart';

class ValetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ValetController());
  }
}
