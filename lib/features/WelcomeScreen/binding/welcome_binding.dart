import 'package:get/get.dart';
import 'package:grauation_project/features/WelcomeScreen/repo/welcome_repository.dart';

import '../controllers/welcome_controller.dart';

class WelcomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WelcomeRepository>(() => WelcomeRepository());
    Get.lazyPut<WelcomeController>(() => WelcomeController(repository: Get.find<WelcomeRepository>()));
  }
}
