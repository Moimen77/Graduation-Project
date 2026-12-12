import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_spacing.dart';

class AppStepProgress extends StatelessWidget {
  const AppStepProgress({
    super.key,
    required this.currentStep,
    this.totalSteps = 2,
  });

  /// 1-based index of the step the user is on.
  final int currentStep;

  /// Number of steps in the flow; the design uses two.
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'الخطوة $currentStep من $totalSteps',
          textAlign: TextAlign.start,
          style: text.labelSmall?.copyWith(
            color: context.theme.colorScheme.onSecondaryContainer,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            for (int step = 1; step <= totalSteps; step++) ...[
              if (step > 1) const SizedBox(width: _segmentGap),
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(_segmentRadius),
                  ),
                  child: LinearProgressIndicator(
                    value: step <= currentStep ? 1 : 0,
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  static const double _segmentGap = 10;
  static const double _segmentRadius = 4;
}
