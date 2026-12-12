import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../controllers/login_controller.dart';
import '../widgets/login_illustration.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            _topGap,
            AppSpacing.xl,
            AppSpacing.xxl,
          ),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'اهلا بيك مرة اخرى 👋',
                  textAlign: TextAlign.center,
                  style: text.labelLarge?.copyWith(color: AppColors.navy),
                ),
                const SizedBox(height: _greetingGap),
                _LabelledField(
                  label: 'البريد الالكتروني',
                  child: TextFormField(
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autofillHints: const <String>[AutofillHints.email],
                    decoration: const InputDecoration(
                      hintText: 'ادخل البريد الالكتروني',
                    ),
                    validator: controller.validateEmail,
                  ),
                ),
                const SizedBox(height: _betweenFields),
                _LabelledField(
                  label: 'كلمة المرور',
                  child: Obx(
                    () => TextFormField(
                      controller: controller.passwordController,
                      obscureText: controller.isPasswordHidden.value,
                      textInputAction: TextInputAction.done,
                      autofillHints: const <String>[AutofillHints.password],
                      decoration: InputDecoration(
                        hintText: 'ادخل كلمة المرور',
                        suffixIcon: IconButton(
                          onPressed: controller.togglePasswordVisibility,
                          tooltip: controller.isPasswordHidden.value
                              ? 'اظهر كلمة المرور'
                              : 'اخفي كلمة المرور',
                          icon: Icon(
                            controller.isPasswordHidden.value
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      validator: controller.validatePassword,
                      onFieldSubmitted: (_) => controller.onLogin(),
                    ),
                  ),
                ),
                const SizedBox(height: _beforeButton),
                Obx(
                  () => SizedBox(
                    height: 70,
                    child: FilledButton(
                      onPressed: controller.isBusy.value
                          ? null
                          : controller.onLogin,
                      child: const Text('تسجيل دخول'),
                    ),
                  ),
                ),
                const SizedBox(height: _beforeIllustration),
                const LoginIllustration(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Measured on the design frame (390 x 844).
  static const double _topGap = 97;
  static const double _greetingGap = 48;
  static const double _betweenFields = 30;
  static const double _beforeButton = 26;
  static const double _beforeIllustration = 77;
}

/// The small bold label that sits above each field, 10 px clear of the border.
class _LabelledField extends StatelessWidget {
  const _LabelledField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          textAlign: TextAlign.start,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppColors.navy,
            fontSize: 17,
          ),
        ),
        const SizedBox(height: _labelGap),
        child,
      ],
    );
  }

  static const double _labelGap = 7;
}
