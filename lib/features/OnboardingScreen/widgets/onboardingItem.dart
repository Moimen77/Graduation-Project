import 'package:get/get.dart';
import 'package:grauation_project/core/constants/TextStyleConst.dart';
import 'package:grauation_project/features/OnboardingScreen/model/onboarding_model.dart';
import 'package:material_ui/material_ui.dart';

class Onboardingitem extends StatelessWidget {
  const Onboardingitem({super.key, required this.model});
  final OnboardingModel model;

  @override
  Widget build(BuildContext context) {
    final h = Get.height;
    final w = Get.width;
    return Column(
      children: [
        SizedBox(
          height: h * 0.30,
          width: w * 0.8,
          child: Image.asset(model.image, fit: BoxFit.contain),
        ),
        SizedBox(height: h * 0.03),
        Text(
          model.title,
          style: cairoStyle(fontSize: 20, fontweight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: h * 0.02),
        Text(
          model.description,
          style: cairoStyle(
            fontSize: 16,
            fontweight: FontWeight.w400,
            fontcolor: context.theme.colorScheme.onBackground.withOpacity(0.7),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
