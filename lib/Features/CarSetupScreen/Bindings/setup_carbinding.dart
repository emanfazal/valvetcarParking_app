import 'package:get/get.dart';
import '../Controller/setupcar_controller.dart';

class SetupCarBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SetupCarController>(() => SetupCarController());
  }
}
