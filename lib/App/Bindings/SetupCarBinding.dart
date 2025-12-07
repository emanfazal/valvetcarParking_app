import 'package:get/get.dart';
import '../Controllers/SetupCarController.dart';

class SetupCarBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SetupCarController>(() => SetupCarController());
  }
}
