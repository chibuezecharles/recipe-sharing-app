import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:recipe_app/app_routes/app_route.dart';

class OnboardingController extends GetxController{
  final PageController pageController = PageController(initialPage: 0);
  var currentPage = 0.obs;
  var totalPages = 3;
  void updatePageIndex(int index){
    currentPage.value = index;
  }
  void nextPage(){
 if (currentPage.value < totalPages -1) {
  pageController.nextPage(
    duration: Duration(milliseconds: 300), 
  curve: Curves.ease
  );
  } else {
    Get.offAllNamed(AppRoutes.getStarted);
  }
}
void previousPage(){
 if (currentPage.value > 0) {
   currentPage.value--;
    pageController.previousPage(
     duration: Duration(milliseconds: 300), curve: Curves.easeInOut
    );
 }
}

//complete onboarding
 void skipOnboarding(){
  _completeOnboarding();
 }
  void _completeOnboarding(){
   Get.offNamed(AppRoutes.getStarted);
}
  @override
  void onClose(){
    pageController.dispose();
  super.onClose();
  }
 double get progress => (currentPage.value + 1)/ totalPages;
}
