import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:recipe_app/app_routes/app_route.dart';

class CreateRecipeController extends GetxController {
  // form controllers
  final recipeNameCtrl = TextEditingController();
  final timeCtrl = TextEditingController();
  final servingsCtrl = TextEditingController();
  final ingredientsCtrl = TextEditingController();
  final stepsCtrl = TextEditingController();

  // category pick
  final selectedCategory = RxnString();

  // picked image path (local file path)
  final pickedImagePath = RxnString();

  // publish loading
  final isPublishing = false.obs;

  final ImagePicker _picker = ImagePicker();

  /// Pick image from gallery (sets pickedImagePath)
  Future<void> pickImageFromGallery() async {
    try {
      final XFile? picked = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
      if (picked != null) {
        pickedImagePath.value = picked.path;
      }
    } catch (e) {
      // optionally show error
      Get.snackbar('Error', 'Could not pick image');
    }
  }

  /// Basic validation used before showing publish dialog
  bool validateForPublish() {
    if (recipeNameCtrl.text.trim().isEmpty) {
      Get.snackbar('Missing', 'Please enter recipe name', snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    if (timeCtrl.text.trim().isEmpty) {
      Get.snackbar('Missing', 'Please enter cooking time', snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    if (servingsCtrl.text.trim().isEmpty) {
      Get.snackbar('Missing', 'Please enter servings', snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    if (selectedCategory.value == null || selectedCategory.value!.trim().isEmpty) {
      Get.snackbar('Missing', 'Please select a category', snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    if (ingredientsCtrl.text.trim().isEmpty) {
      Get.snackbar('Missing', 'Please enter ingredients', snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    if (stepsCtrl.text.trim().isEmpty) {
      Get.snackbar('Missing', 'Please enter step-by-step instructions', snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    return true;
  }

  /// Publish action: simulate API, then clear form and navigate to success screen
  Future<void> publish() async {
    if (!validateForPublish()) return;

    isPublishing.value = true;
    await Future.delayed(const Duration(seconds: 2)); 
    isPublishing.value = false;

    // Clear form
    recipeNameCtrl.clear();
    timeCtrl.clear();
    servingsCtrl.clear();
    ingredientsCtrl.clear();
    stepsCtrl.clear();
    selectedCategory.value = null;
    pickedImagePath.value = null;

    // Navigate to success screen
    Get.offAllNamed(AppRoutes.publishSuccess);
  }

  @override
  void onClose() {
    recipeNameCtrl.dispose();
    timeCtrl.dispose();
    servingsCtrl.dispose();
    ingredientsCtrl.dispose();
    stepsCtrl.dispose();
    super.onClose();
  }
}
