import 'package:get/get.dart';
import 'package:grauation_project/core/constants/TextStyleConst.dart';
import 'package:material_ui/material_ui.dart';

class FilledButtonWidget extends StatelessWidget {
  const FilledButtonWidget({super.key, required this.text, this.onPressed});
  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: cairoStyle(fontcolor: context.theme.colorScheme.onPrimary, fontweight: FontWeight.bold , fontSize: 20),
        ),
      ),
    );
  }
}
