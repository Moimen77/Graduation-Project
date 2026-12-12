import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../model/user_role.dart';
import '../repo/choose_usage_repository.dart';

class ChooseUsageController extends GetxController {
  ChooseUsageController({required this._repository});

  final ChooseUsageRepository _repository;

  /// No card is highlighted until the user picks one, as in the design.
  final Rx<UserRole?> selectedRole = Rx<UserRole?>(null);

  /// True while the choice is being saved, so a double tap can't push twice.
  final RxBool isBusy = false.obs;

  @override
  void onInit() {
    super.onInit();
    selectedRole.value = _repository.savedRole;
  }

  void selectRole(UserRole role) => selectedRole.value = role;

  Future<void> onContinue() async {
    if (isBusy.value) return;

    final UserRole? role = selectedRole.value;
    if (role == null) {
      Get.snackbar(
        'اختار الأول',
        'حدد مين هيستخدم التطبيق عشان نكمل.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isBusy.value = true;
    try {
      await _repository.saveRole(role);
      switch (role) {
        case UserRole.patient:
          Get.toNamed(AppRoutes.signupPatientRoute);
        case UserRole.companion:
        case UserRole.doctor:
          Get.snackbar(
            'لسه مش جاهز',
            'شاشة تسجيل ${role.title} لسه متعملتش.',
            snackPosition: SnackPosition.BOTTOM,
          );
      }
    } finally {
      isBusy.value = false;
    }
  }
}
