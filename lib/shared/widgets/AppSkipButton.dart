import 'package:material_ui/material_ui.dart';

class AppSkipButton extends StatelessWidget {
  const AppSkipButton({
    super.key,
    this.label = 'تخطي',
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: color.primary,
        backgroundColor: color.onPrimary,
        side: BorderSide(color: color.primary, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
      child: Text(label),
    );
  }
}
