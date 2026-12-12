import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/enums/faliure.dart';
import '../../../core/utils/AppSnackPar.dart';
import '../repo/login_repository.dart';

class LoginController extends GetxController {
  LoginController({required LoginRepository repository})
    : _repository = repository;

  final LoginRepository _repository;

  /// Owned by the view's [Form]; the fields validate through it.
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxBool isPasswordHidden = true.obs;

  /// True while the request is in flight, so a double tap can't send twice.
  final RxBool isBusy = false.obs;

  /// Matches the server's rule loosely: something before and after the @, and a
  /// dot in the domain.
  static final RegExp _emailPattern = RegExp(
    r'^[\w.+-]+@[\w-]+\.[\w.-]+$',
  );

  @override
  void onInit() {
    super.onInit();
    final String? email = _repository.lastEmail;
    if (email != null && email.isNotEmpty) emailController.text = email;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() =>
      isPasswordHidden.value = !isPasswordHidden.value;

  String? validateEmail(String? value) {
    final String email = (value ?? '').trim();
    if (email.isEmpty) return 'اكتب البريد الالكتروني';
    if (!_emailPattern.hasMatch(email)) return 'صيغة البريد مش صح';
    return null;
  }

  String? validatePassword(String? value) {
    final String password = value ?? '';
    if (password.isEmpty) return 'اكتب كلمة المرور';
    if (password.length < 8) return 'كلمة المرور أقل من 8 حروف';
    return null;
  }

  Future<void> onLogin() async {
    if (isBusy.value) return;

    final FormState? form = formKey.currentState;
    if (form == null || !form.validate()) {
      AppSnackBar.warning(
        'في بيانات ناقصة أو صيغة غلط',
        title: 'راجع الحقول اللي تحت',
      );
      return;
    }

    isBusy.value = true;
    try {
      await _repository.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      // TODO(route): open the home screen once it exists in AppPages. There is
      // no home route in the app yet, so nothing is pushed here on success.
    } on Failure catch (failure) {
      AppSnackBar.failure(failure);
    } finally {
      isBusy.value = false;
    }
  }
}
