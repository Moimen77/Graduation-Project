import 'package:get/get.dart';
import 'package:grauation_project/core/utils/myServices.dart';
import 'package:grauation_project/features/OnboardingScreen/data/onboardingmodels.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  var currentIndex = 0.obs;
  final prefs = Get.find<Myservices>().sharedPref;
  void changePage(int index) {
    currentIndex.value = index;
    pageController.animateToPage(index, curve: Curves.easeInOut, duration: Duration(milliseconds:300 ));
    update();
  }

  void next() {
    if (currentIndex.value < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      finish();
    }
  }

  void finish() {
    prefs.setBool("onBoardingSeen", true);
    Get.offAllNamed("/login"); // روح للّوجن
  }
}
