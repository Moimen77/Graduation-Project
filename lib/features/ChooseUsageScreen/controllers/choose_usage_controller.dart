import 'package:get/get.dart';
import 'package:grauation_project/core/utils/AppSnackPar.dart';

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
      AppSnackBar.info(
        'اختار الأول',
        title: 'حدد مين هيستخدم التطبيق عشان نكمل.',
        actionLabel: 'رجوع',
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
        AppSnackBar.info(
            'لسه مش جاهز',
            title: 'شاشة تسجيل ${role.title} لسه متعملتش.',
            actionLabel: 'رجوع',
          );
      }
    } finally {
      isBusy.value = false;
    }
  }
}
