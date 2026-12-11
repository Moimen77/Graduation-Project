import 'package:get/get.dart';
import 'package:grauation_project/features/OnboardingScreen/binding/onboarding_binding.dart';
import 'package:grauation_project/features/OnboardingScreen/view/onboarding_view.dart';
import 'package:grauation_project/routes/app_pages.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.onboarding,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
  ];
}
