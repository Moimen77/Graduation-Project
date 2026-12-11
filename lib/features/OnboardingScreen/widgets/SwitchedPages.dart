import 'package:get/get.dart';
import 'package:grauation_project/features/OnboardingScreen/controllers/onboardingController.dart';
import 'package:grauation_project/features/OnboardingScreen/data/onboardingmodels.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/onboardingItem.dart';
import 'package:material_ui/material_ui.dart';

class Switchedpages extends StatelessWidget {
  const Switchedpages({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GetBuilder<OnboardingController>(
        builder: (controller) => PageView.builder(
          controller: controller.pageController,
          onPageChanged: controller.changePage,
          itemCount: pages.length,
          itemBuilder: (context, index) {
            return Onboardingitem(model: pages[index]);
          },
        ),
      ),
    );
  }
}
