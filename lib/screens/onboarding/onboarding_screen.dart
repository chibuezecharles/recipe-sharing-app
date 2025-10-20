import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/controller/onboarding_controller.dart';
import 'package:recipe_app/models/onboarding_model.dart';
import 'package:recipe_app/screens/onboarding/onboarding_pages.dart';
import 'package:recipe_app/utils/constants/app_images.dart';
import 'package:recipe_app/utils/constants/app_string.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});
  final List<OnboardingModel> onboardingPages =[
OnboardingModel(
  title: AppStrings.onboardingTitle1,
 subtitle: AppStrings.onboardingSubtitle1, 
 imagePath: AppImages.onboarding1
 ),
 OnboardingModel(
  title: AppStrings.onboardingTitle2,
 subtitle: AppStrings.onboardingSubtitle2, 
 imagePath: AppImages.onboarding2
 ),
OnboardingModel(
  title: AppStrings.onboardingTitle3,
 subtitle: AppStrings.onboardingSubtitle3, 
 imagePath: AppImages.onboarding3
 ),  
  ];
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
             PageView.builder(
            itemCount: onboardingPages.length,
            controller: controller.pageController,
            onPageChanged: (value) => controller.updatePageIndex(value),
              itemBuilder:(context, index) => OnboardingPage(
                  model: onboardingPages[index],
                ),
      ),
      Positioned(
        top: 16,
        right: 16,
        child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
  onPressed: controller.skipOnboarding,
  child: Text(
    AppStrings.skip,
    style: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
  ),
),
      ),
        Positioned(
          bottom: 8,
          left: 0,
          right: 0,
        child:

        // Bottom section
Obx(() => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    const SizedBox(height: 12),

    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Page indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              onboardingPages.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: controller.currentPage.value == index ? 16 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: controller.currentPage.value == index
                      ? Colors.green
                      : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ),

          const Spacer(),

          // Next / Get Started button
          controller.currentPage.value == onboardingPages.length - 1
              ? ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: controller.nextPage,
                  child: const Text(
                    "Get Started",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              : GestureDetector(
                  onTap: controller.nextPage,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
        ],
      ),
    ),
  ],
))
           
            ),
          ],
        ),
      ),
    );
  }
}