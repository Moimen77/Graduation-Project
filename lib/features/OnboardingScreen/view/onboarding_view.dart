import 'package:get/get.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/GroupDouts.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/SwitchedPages.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/onboardingButton.dart';
import 'package:grauation_project/shared/widgets/AppSkipButton.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: Get.width * 0.03),
          child: Column(
            children: [
              SizedBox(height: Get.height * 0.05),
              Switchedpages(),
              SizedBox(height: Get.height * 0.05),
              Groupdouts(),
              SizedBox(height: Get.height * 0.05),
              Padding(
                padding: EdgeInsets.only(bottom: Get.height * 0.05),
                child: SizedBox(
                  height: Get.height * 0.06,
                  child: Row(
                    children: [
                      Expanded(child: AppSkipButton(onPressed: () {})),
                      SizedBox(width: Get.width * 0.03),
                      Expanded(child: Onboardingbutton(text: 'التالي')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
