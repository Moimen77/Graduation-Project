import 'package:get/get.dart';
import 'package:grauation_project/core/constants/TextStyleConst.dart';
import 'package:grauation_project/features/OnboardingScreen/controllers/onboardingController.dart';
import 'package:material_ui/material_ui.dart';

class Skiptextbutton extends GetView<OnboardingController> {
  const Skiptextbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: TextButton(
        child: Text(
          'تخطي',
          style: cairoStyle(fontcolor: context.theme.primaryColor),
        ),
        onPressed: () {
          controller.finish();
        },
      ),
    );
  }
}
