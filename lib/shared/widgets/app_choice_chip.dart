import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
class AppChoiceChip extends StatelessWidget {
  const AppChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    this.onSelected,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;

  @override
Widget build(BuildContext context) {
  return Material(
    color: Colors.transparent,
    child: ChoiceChip(
      label: Text(label),
      labelPadding:  EdgeInsets.zero,
      selected: selected,
      onSelected: onSelected,
      showCheckmark: false,
      shape: const StadiumBorder(),
      side: BorderSide(
        color: selected
            ? AppColors.secondary
            : AppColors.chipBorderUnselected,
        width: 2,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 28,
        vertical: 14,
      ),
      color: WidgetStateProperty.resolveWith<Color?>((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.chipSelected
            : AppColors.chipUnselected;
      }),
      labelStyle: TextStyle(
        fontSize: 22,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
        color: AppColors.navy,
      ),
      materialTapTargetSize: MaterialTapTargetSize.padded,
    ),
  );
}
}
