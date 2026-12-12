import 'package:get/get.dart';
import 'package:grauation_project/routes/app_pages.dart';

import '../repo/signup_success_repository.dart';

class SignupSuccessController extends GetxController {
  SignupSuccessController({required SignupSuccessRepository repository})
    : _repository = repository;

  final SignupSuccessRepository _repository;

  /// (`Get.offAllNamed(...)`); the design does not say which screen comes next.
  Future<void> onStartPressed() async {
    await _repository.markSignupFinished();
    Get.offAllNamed(AppRoutes.loginRoute);
  }
}
