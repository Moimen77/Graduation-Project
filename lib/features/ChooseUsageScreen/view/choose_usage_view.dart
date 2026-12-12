import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/onboardingButton.dart';
import 'package:grauation_project/shared/widgets/app_step_progress.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../controllers/choose_usage_controller.dart';
import '../model/user_role.dart';
import '../widgets/usage_option_card.dart';

class ChooseUsageView extends GetView<ChooseUsageController> {
  const ChooseUsageView({super.key});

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppStepProgress(currentStep: 1),
              const SizedBox(height: 30),
              Text(
                'من سيستخدم التطبيق؟',
                textAlign: TextAlign.center,
                style: text.headlineSmall,
              ),
              const SizedBox(height: 30),
              Obx(
                () => Column(
                  children: [
                    for (final UserRole role in UserRole.values) ...[
                      if (role != UserRole.values.first)
                        const SizedBox(height: 28),
                      UsageOptionCard(
                        role: role,
                        selected: controller.selectedRole.value == role,
                        onTap: () => controller.selectRole(role),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 26 ),
              Obx(
                () => SizedBox(
                  height: 60,
                  child: FilledButtonWidget(text: 'متابعة', onPressed: () => controller.isBusy.value ? null : controller.onContinue)),
              ),
            ],
                      ),
                    ),
      ),
      );
                   
                
                
  }

}
