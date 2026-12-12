import 'package:get/get.dart';
import 'package:grauation_project/routes/app_pages.dart';
import '../repo/welcome_repository.dart';

class WelcomeController extends GetxController {
  WelcomeController( {required this._repository});
  

  final WelcomeRepository _repository;

  /// True while a destination is opening, so a double tap can't push twice.
  final RxBool isBusy = false.obs;

  Future<void> onCreateAccount() => _open(AppRoutes.signUpRoute);

  Future<void> onLogin() => _open(AppRoutes.loginRoute);

  Future<void> _open(String route) async {
    if (isBusy.value) return;
    isBusy.value = true;
    try {
      await _repository.markWelcomeSeen();
      Get.toNamed(route);
    } finally {
      isBusy.value = false;
    }
  }
}
