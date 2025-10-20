import 'package:get/get.dart';
import 'package:recipe_app/controller/create_recipe_controller.dart';

class CreateRecipeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateRecipeController>(() => CreateRecipeController());
  }
}
