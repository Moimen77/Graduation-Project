import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grauation_project/core/utils/Valid.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/onboardingButton.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_step_progress.dart';
import '../controllers/signup_patient_controller.dart';
import '../widgets/labeled_field.dart';

class SignupPatientView extends GetView<SignupPatientController> {
  const SignupPatientView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            48,
            AppSpacing.xl,
            AppSpacing.xxl,
          ),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AppStepProgress(currentStep: 2),
                const SizedBox(height: 30),
                Text(
                  'ابدأ ب انشاء حسابك',
                  textAlign: TextAlign.start,
                  style: text.headlineSmall,
                ),
                const SizedBox(height: 23),
                LabeledField(
                  label: 'الاسم',
                  child: TextFormField(
                    controller: controller.nameController,
                    textInputAction: TextInputAction.next,
                    validator:  (val) {
                      return validstring(val ?? '', 3, 50, 'Username');
                    },
                    decoration: const InputDecoration(
                      hintText: 'الاسم بالكامل',
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                LabeledField(
                  label: 'البريد الإلكتروني',
                  child: TextFormField(
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator:  (val) {
                      return validstring(val ?? '', 3, 50, 'email');
                    },
                    decoration: const InputDecoration(
                      hintText: 'name@example.com',
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                LabeledField(
                  label: 'نوع الحالة المرضية',
                  child: Obx(
                    () => DropdownButtonFormField<String>(
                      initialValue: controller.condition.value.isEmpty
                          ? null
                          : controller.condition.value,
                      isExpanded: true,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded),
                      iconEnabledColor: AppColors.ink,
                      hint: const Text('اختيار نوع الحالة'),
                      items: [
                        for (final String option
                            in controller.conditionOptions)
                          DropdownMenuItem<String>(
                            value: option,
                            child: Text(option),
                          ),
                      ],
                      onChanged: controller.selectCondition,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                LabeledField(
                  label: 'كلمة المرور',
                  child: Obx(
                    () => TextFormField(
                      controller: controller.passwordController,
                      obscureText: controller.obscurePassword.value,
                      textInputAction: TextInputAction.done,
                      validator:  (val) {
                        return validstring(val ?? '', 8, 100, 'Password');
                      },
                      decoration: InputDecoration(
                        hintText: '8 أحرف على الأقل',
                        suffixIcon: IconButton(
                          onPressed: controller.togglePasswordVisibility,
                          icon: Icon(
                            controller.obscurePassword.value
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                          tooltip: controller.obscurePassword.value
                              ? 'إظهار كلمة المرور'
                              : 'إخفاء كلمة المرور',
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Obx(
                  () => SizedBox(
                    height: AppSizes.buttonHeight,
                    child:  FilledButtonWidget (
                      text: 'إنشاء حساب',
                      onPressed: controller.isBusy.value
                          ? null
                          : controller.onContinue,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('لديك حساب بالفعل؟', style: text.bodySmall),
                    TextButton(
                      onPressed: controller.onLogin,
                      child: Text(
                        'تسجيل دخول',
                        style: text.bodySmall?.copyWith(
                          color: AppColors.secondaryDark,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.secondaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
