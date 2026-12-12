import 'package:get/get.dart';

import '../repo/signup_success_repository.dart';

class SignupSuccessController extends GetxController {
  SignupSuccessController({required SignupSuccessRepository repository})
    : _repository = repository;

  final SignupSuccessRepository _repository;

  /// "ابدأ": closes the sign-up flow and hands over to the app.
  ///
  /// TODO(nav): open the main app route here once it exists
  /// (`Get.offAllNamed(...)`); the design does not say which screen comes next.
  Future<void> onStartPressed() async {
    await _repository.markSignupFinished();
    Get.snackbar(
      'الشاشة الرئيسية',
      'الشاشة اللي بعد كده لسه مش متحددة، فالتسجيل اتسجل وخلاص.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
