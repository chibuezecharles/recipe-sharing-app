import 'package:get/get.dart';
import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/binding/auth_binding.dart';


class SplashController extends GetxController{
  final StorageService _storageService = Get.find<StorageService>();
  @override
  void onInit(){
    super.onInit();
    navigateToNextScreen();
  }
  void navigateToNextScreen(){
    Future.delayed(Duration(seconds: 5), (){
      if(_storageService.isFirstTime){
        _storageService.setFirstTime(true);
        Get.offNamed(AppRoutes.onboarding);
      }     
    });
  }
}