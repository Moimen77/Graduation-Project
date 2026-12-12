import 'package:get/get.dart';
import 'package:grauation_project/core/constants/TextStyleConst.dart';
import 'package:grauation_project/features/OnboardingScreen/controllers/onboardingController.dart';
import 'package:material_ui/material_ui.dart';

class Onboardingbutton extends GetView<OnboardingController> {
  const Onboardingbutton({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: controller.next,
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: cairoStyle(fontcolor: Colors.white, fontweight: FontWeight.bold , fontSize: 20),
        ),
      ),
    );
  }
}
