import 'package:get/get.dart';

import '../controllers/signup_success_controller.dart';
import '../repo/signup_success_repository.dart';

class SignupSuccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupSuccessRepository>(() => SignupSuccessRepository());
    Get.lazyPut<SignupSuccessController>(
      () => SignupSuccessController(
        repository: Get.find<SignupSuccessRepository>(),
      ),
    );
  }
}
