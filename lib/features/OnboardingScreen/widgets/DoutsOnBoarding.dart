import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class Doutsonboarding extends StatelessWidget {
  const Doutsonboarding({super.key, required this.isactive});
  final bool isactive;

  @override
  Widget build(BuildContext context) {
    final color = isactive
        ? context.theme.primaryColor
        : context.theme.colorScheme.outline;
    return AnimatedContainer(
      width: isactive ? 20 : 10,
      height: 10,
      margin: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color,
      ),
      duration: Duration(milliseconds: 300),
    );
  }
}
