import 'package:get/get.dart';
import 'package:grauation_project/features/OnboardingScreen/controllers/onboardingController.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}
