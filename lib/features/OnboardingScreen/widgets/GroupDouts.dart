import 'package:get/get.dart';
import 'package:grauation_project/features/OnboardingScreen/controllers/onboardingController.dart';
import 'package:grauation_project/features/OnboardingScreen/data/onboardingmodels.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/DoutsOnBoarding.dart';
import 'package:material_ui/material_ui.dart';

class Groupdouts extends StatelessWidget {
  const Groupdouts({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingController>(
      builder: (controller) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(pages.length, (index) {
          return Doutsonboarding(
            isactive: controller.currentIndex.value == index,
          );
        }),
      ),
    );
  }
}
