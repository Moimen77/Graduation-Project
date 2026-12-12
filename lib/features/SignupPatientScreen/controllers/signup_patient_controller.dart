import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grauation_project/core/utils/AppSnackPar.dart';

import '../../../routes/app_pages.dart';
import '../repo/signup_patient_repository.dart';

class SignupPatientController extends GetxController {
  SignupPatientController({required SignupPatientRepository repository})
    : _repository = repository;

  final SignupPatientRepository _repository;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Chosen "نوع الحالة المرضية"; empty until the user picks one.
  final RxString condition = ''.obs;

  /// Options for the condition dropdown, loaded from the backend.
final RxList<String> conditionOptions = <String>[
  'مستقر',
  'ضعف في الحركة',
  'شلل نصفي بالجانب الأيمن',
  'شلل نصفي بالجانب الأيسر',
  'صعوبة في الكلام',
  'اضطرابات في التوازن',
  'صعوبة في البلع',
  'ضعف في الذاكرة والتركيز',
  'اضطرابات في الرؤية',
  'يحتاج إلى مساعدة في المشي',
  'طريح الفراش',
  'يحتاج إلى جلسات علاج طبيعي',
  'يحتاج إلى تأهيل وظيفي',
].obs;

  final RxBool obscurePassword = true.obs;
  final RxBool isBusy = false.obs;

  @override
  void onInit() {
    super.onInit();
    //_loadConditionOptions();
  }

  Future<void> _loadConditionOptions() async {
    try {
      // conditionOptions.assignAll(await _repository.loadConditionOptions());
       conditionOptions.assignAll(conditionOptions);
    } catch (_) {
      // An empty list keeps the field usable with its hint.
      conditionOptions.clear();
    }
  }

  void selectCondition(String? value) {
    if (value != null) condition.value = value;
  }

  void togglePasswordVisibility() => obscurePassword.toggle();

  void onLogin() => Get.toNamed(AppRoutes.signupSuccessRoute);

  Future<void> onContinue() async {
    if (isBusy.value) return;
    if (!(formKey.currentState?.validate() ?? false)) return;

    isBusy.value = true;
    try {
      await _repository.registerPatient(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        conditionType: condition.value.isEmpty ? null : condition.value,
        password: passwordController.text,
      );
      Get.toNamed(AppRoutes.signupSuccessRoute);
    } on SignupNotConnectedException {
      AppSnackBar.error(
        'مقدرناش نكمل',
      );
    } catch (_) {
      AppSnackBar.error(
        'مقدرناش نكمل',
      );
      Get.snackbar(
        'مقدرناش نكمل',
        'حصل خطأ، جرب تاني.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isBusy.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
