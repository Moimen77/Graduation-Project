import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

/// Label above a field, as in the sign-up design: "الاسم", "البريد
/// الإلكتروني", "نوع الحالة المرضية", "كلمة المرور".
///
/// The field itself is passed in, so the same label works for a text field, a
/// dropdown or any other input without duplicating the decoration.
class LabeledField extends StatelessWidget {
  const LabeledField({super.key, required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          textAlign: TextAlign.start,
          style: text.labelMedium?.copyWith(color: AppColors.ink),
        ),
        const SizedBox(height: AppSpacing.md),
        child,
      ],
    );
  }
}
