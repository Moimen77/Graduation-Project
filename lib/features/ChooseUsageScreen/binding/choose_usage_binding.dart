import 'package:get/get.dart';

import '../controllers/choose_usage_controller.dart';
import '../repo/choose_usage_repository.dart';

class ChooseUsageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChooseUsageRepository>(() => ChooseUsageRepository());
    Get.lazyPut<ChooseUsageController>(
      () => ChooseUsageController(repository: Get.find<ChooseUsageRepository>()),
    );
  }
}
