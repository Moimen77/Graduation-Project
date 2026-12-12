import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_icon_circle.dart';
import '../model/home_need.dart';

/// One of the eight need cards: the tinted icon circle on top, the label
/// under it, both centred inside the white bordered card.
class NeedCard extends StatelessWidget {
  const NeedCard({super.key, required this.need, this.onTap});

  final HomeNeed need;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: need.label,
      child: AppCard(
        onTap: onTap,
        padding: EdgeInsets.zero,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIconCircle(icon: need.icon, size: iconCircleSize),
            const SizedBox(height: AppSpacing.md),
            Text(
              need.label,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(
                color: AppColors.navy,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Measured on the design: a 56 px circle inside the 120 px card.
  static const double iconCircleSize = 56;
}
