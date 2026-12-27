import 'package:get/get.dart';
import 'package:p2p_communicator_test/bindings/global_bindings.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(
          tracker: GlobalBindings.tracker,
          communicator: GlobalBindings.p2pCommunicator,
          p2pRepository: GlobalBindings.p2pRepository,
          nodeController: Get.find()),
    );
  }
}
