import 'package:get/get.dart';
import 'package:grauation_project/features/OnboardingScreen/controllers/onboardingController.dart';
import 'package:grauation_project/features/OnboardingScreen/data/onboardingmodels.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/GroupDouts.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/SwitchedPages.dart';
import 'package:grauation_project/features/OnboardingScreen/widgets/onboardingButton.dart';
import 'package:grauation_project/routes/app_pages.dart';
import 'package:grauation_project/shared/widgets/AppSkipButton.dart';
import 'package:flutter/material.dart';
class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: controller.currentIndex.value != 0? AppBar(
        leading:   IconButton(onPressed: (){
        controller.changePage(controller.currentIndex.value  -1);   
        }, icon: Icon(Icons.arrow_back, size: 23,)),
          ): AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
          ),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.03),
              child: 
               
                   Column(
                    children: [
                      SizedBox(height: Get.height * 0.05),
                      Switchedpages(),
                      SizedBox(height: Get.height * 0.05),
                      Groupdouts(),
                      SizedBox(height: Get.height * 0.05),
                      Padding(
                        padding: EdgeInsets.only(bottom: Get.height * 0.05),
                        child: 
                            controller.currentIndex.value  != pages.length -1 ? SizedBox(
                              height: Get.height * 0.07,
                              child:  Row(
                                children: [
                                  Expanded(child: AppSkipButton(onPressed: () {})),
                                  SizedBox(width: Get.width * 0.03),
                                  Expanded(child:FilledButtonWidget(text: 'التالي', onPressed: (){
                                    controller.next();
                                  },)),
                                ],
                              ),
                            ):Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: SizedBox(
                                height: Get.height * 0.07,
                                child: FilledButtonWidget(text: 'المتابعه للتسجيل', onPressed: (){
                                 Get.toNamed(AppRoutes.welcome);
                                })),
                            )
                        
                        ),
                          
                    ],
              ),
            ),
          ),
        );
      }
    );
  }
}
