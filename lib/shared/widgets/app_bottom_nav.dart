import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_theme.dart';

/// Bottom navigation bar from the design: flat white strip with a thin top
/// border, icon above label, blue when selected and grey otherwise. This is a
/// plain widget rather than NavigationBar so the label never gets clipped by
/// the Material indicator area.
class AppBottomNavItem {
  const AppBottomNavItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    this.onTap,
  });

  final List<AppBottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.navBarHeight,
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      // Material (not a Container colour) so the InkWell ripple is visible.
      child: Material(
        color: AppColors.surface,
        child: Row(
          children: List<Widget>.generate(items.length, (int i) {
            final bool selected = i == currentIndex;
            final Color color =
                selected ? AppColors.primary : AppColors.navUnselected;
            return Expanded(
              child: Semantics(
                button: true,
                selected: selected,
                child: InkWell(
                  onTap: onTap == null ? null : () => onTap!(i),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(items[i].icon, size: 26, color: color),
                      const SizedBox(height: 4),
                      Text(
                        items[i].label,
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 16,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w500,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
