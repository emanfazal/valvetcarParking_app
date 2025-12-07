import 'package:get/get.dart';

import '../Controllers/ValvetControlelr.dart';

class ValetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ValetController());
  }
}
