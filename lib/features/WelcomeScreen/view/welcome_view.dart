import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/onboardingButton.dart';
import 'package:grauation_project/shared/widgets/AppSkipButton.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../controllers/welcome_controller.dart';
import '../widgets/welcome_illustration.dart';

class WelcomeView extends GetView<WelcomeController> {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/decor_layer.png',
              fit: BoxFit.fitWidth,
              alignment: Alignment.topCenter,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xl,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const WelcomeIllustration(),
                          // 64 in the design: the drawing sits well above the
                          // greeting, and AppSpacing tops out at 32.
                          const SizedBox(height: AppSpacing.xxl * 2),
                          Text(
                            'أهلًا بك',
                            textAlign: TextAlign.center,
                            style: text.displaySmall?.copyWith(
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            'صوتك يوصل، وتمارينك معاك',
                            textAlign: TextAlign.center,
                            style: text.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    0,
                    AppSpacing.xl,
                    AppSpacing.xxl,
                  ),
                  child: Obx(
                    () => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FilledButtonWidget(
                          onPressed: controller.isBusy.value
                              ? null
                              : controller.onCreateAccount,
                          text: 'ابدأ',
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        AppSkipButton(
                          onPressed: controller.isBusy.value
                              ? null
                              : controller.onLogin,
                              label: 'تسجيل الدخول',
                         
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
