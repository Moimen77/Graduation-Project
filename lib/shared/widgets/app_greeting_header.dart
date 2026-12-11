import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radii.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

/// The greeting card at the top of the home screen: white, 12 radius, soft
/// shadow, title on the right and a bordered icon button on the left.
class AppGreetingHeader extends StatelessWidget {
  const AppGreetingHeader({
    super.key,
    required this.title,
    this.trailingIcon = Icons.notifications_none_rounded,
    this.onTrailingTap,
  });

  final String title;
  final IconData trailingIcon;
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.headerCardHeight,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadii.card)),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        // RTL: the first child is on the right, so the title comes first.
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const Spacer(),
          _BorderedIcon(icon: trailingIcon, onTap: onTrailingTap),
        ],
      ),
    );
  }
}

class _BorderedIcon extends StatelessWidget {
  const _BorderedIcon({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    // The transparent Material lets the splash paint above the white card
    // behind it (otherwise the card hides the ripple).
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Icon(icon, size: 26, color: AppColors.navy),
        ),
      ),
    );
  }
}
