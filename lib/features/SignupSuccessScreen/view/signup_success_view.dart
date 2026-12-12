import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../controllers/signup_success_controller.dart';
import '../widgets/success_illustration.dart';

/// The confirmation screen: drawing, "حسابك جاهز!" and the "ابدأ" button.
///
/// It only reports what the repository already confirmed; it is not shown from
/// a local guess, see [SignupPatientController.onContinue].
class SignupSuccessView extends GetView<SignupSuccessController> {
  const SignupSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            _topInset,
            AppSpacing.xl,
            AppSpacing.xxl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(child: SuccessIllustration()),
              const SizedBox(height: _illustrationToTitle),
              Text(
                'حسابك جاهز!',
                textAlign: TextAlign.center,
                style: text.displaySmall?.copyWith(color: AppColors.ink),
              ),
              const SizedBox(height: _titleToButton),
              SizedBox(
                height: AppSizes.buttonHeight,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                    ),
                  ),
                  onPressed: controller.onStartPressed,
                  child: const Text('ابدأ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Measured on the 390 x 844 frame: drawing 180-396, title 464, button 630.
  static const double _topInset = 134;
  static const double _illustrationToTitle = 60;
  static const double _titleToButton = 136;
}
