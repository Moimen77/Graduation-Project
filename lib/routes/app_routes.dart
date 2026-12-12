import 'package:get/get.dart';
import 'package:grauation_project/features/ChooseUsageScreen/binding/choose_usage_binding.dart';
import 'package:grauation_project/features/ChooseUsageScreen/view/choose_usage_view.dart';
import 'package:grauation_project/features/HomeScreen/binding/home_binding.dart';
import 'package:grauation_project/features/HomeScreen/view/home_view.dart';
import 'package:grauation_project/features/LoginScreen/binding/login_binding.dart';
import 'package:grauation_project/features/LoginScreen/view/login_view.dart';
import 'package:grauation_project/features/OnboardingScreen/binding/onboarding_binding.dart';
import 'package:grauation_project/features/OnboardingScreen/view/onboarding_view.dart';
import 'package:grauation_project/features/SignupPatientScreen/binding/signup_patient_binding.dart';
import 'package:grauation_project/features/SignupPatientScreen/view/signup_patient_view.dart';
import 'package:grauation_project/features/SignupSuccessScreen/binding/signup_success_binding.dart';
import 'package:grauation_project/features/SignupSuccessScreen/view/signup_success_view.dart';
import 'package:grauation_project/features/WelcomeScreen/binding/welcome_binding.dart';
import 'package:grauation_project/features/WelcomeScreen/view/welcome_view.dart';
import 'package:grauation_project/routes/app_pages.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.onboarding,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.welcome,
      page: ()  => WelcomeView(),
      binding: WelcomeBinding(),
    ),
    GetPage(
      name: AppRoutes.chooseUsage,
      page: () => ChooseUsageView(),
      binding: ChooseUsageBinding(),
    ),
    GetPage(
      name: AppRoutes.signupPatientRoute,
      page: () => const SignupPatientView(),
      binding: SignupPatientBinding(),
    ),
     GetPage(
      name: AppRoutes.signupSuccessRoute,
      page: () => const SignupSuccessView(),
      binding: SignupSuccessBinding(),
    ),
     GetPage(
      name: AppRoutes.loginRoute,
      page: () =>  LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.homeRoute,
      page: () =>  const HomeView(),
      binding: HomeBinding(), 
    ),
  ];
}
