import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radii.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_icon_circle.dart';
import '../model/user_role.dart';

/// One of the three audience cards on the "من سيستخدم التطبيق؟" step.
///
/// White card with the 1 px slate border from [AppTheme.cardDecoration], an
/// icon circle on the right and the two text lines on the left. The selected
/// card uses the teal border and pale fill the chips already use, so the
/// "picked" look is the same across the app.
class UsageOptionCard extends StatelessWidget {
  const UsageOptionCard({
    super.key,
    required this.role,
    required this.selected,
    this.onTap,
  });

  final UserRole role;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.chipSelected : AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(AppRadii.card)),
          side: BorderSide(
            color: selected ? AppColors.secondary : AppColors.outline,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: _cardPadding,
              vertical: _cardPadding,
            ),
            child: Row(
              children: [
                AppIconCircle(icon: role.icon, size: _iconCircle),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        role.title,
                        style: text.titleLarge?.copyWith(
                          color: AppColors.navy,
                        ),
                      ),
                      Text(role.subtitle, style: text.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Measured on the design: 56 px circle, 18 px card padding.
  static const double _iconCircle = 56;
  static const double _cardPadding = 18;
}
