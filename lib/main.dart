import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:recipe_app/app_pages/app_page.dart';
import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/binding/auth_binding.dart';
// import 'package:recipe_app/services/api_services.dart';


void main() async{
    WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put(StorageService(), permanent: true);
  // Get.put(ApiService(), permanent: true);
  runApp(const RecipeHubApp());
}

class RecipeHubApp extends StatelessWidget {
  const RecipeHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Recipe Hub',
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
      initialRoute: AppRoutes.splash,
      getPages:AppPages.pages,
    );
  }
}