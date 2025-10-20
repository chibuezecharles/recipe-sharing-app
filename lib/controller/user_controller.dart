import 'package:get/get.dart';
import 'package:recipe_app/data/recipe_data.dart';
import 'package:recipe_app/models/recipe_model.dart';
import 'package:recipe_app/models/user_model.dart';
import 'package:image_picker/image_picker.dart';

class UserController extends GetxController {
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final RxList<Recipe> createdRecipes = <Recipe>[].obs;
  final RxList<Recipe> favoriteRecipes = <Recipe>[].obs;
  var profileImagePath = ''.obs;
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    fetchUserData('user_123');
  }

  Future<void> pickImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      profileImagePath.value = pickedFile.path;
    }
  }

  // If you want camera option
  Future<void> pickFromCamera() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      profileImagePath.value = pickedFile.path;
    }
  }


  void fetchUserData(String userId) {
    currentUser.value = UserModel(
      id: 'user_123',
      name: 'Alex Drapper',
      email: '@alex23903',
      profileImageUrl: 'assets/images/profile_image.jpg',
      favoriteRecipeIds: ['r2'].obs,
      bio: '',
    );

    createdRecipes.assignAll(
      recipes.where((recipe) => recipe.createdByUserId == userId).toList(),
    );

    _updateFavoriteRecipesList();
  }

  void toggleFavorite(String recipeId) {
    if (currentUser.value != null) {
      final favIds = currentUser.value!.favoriteRecipeIds;
      if (favIds.contains(recipeId)) {
        favIds.remove(recipeId);
      } else {
        favIds.add(recipeId);
      }
      currentUser.refresh();
      _updateFavoriteRecipesList();
    }
  }

  void updateUserProfile({
    required String name,
    required String email,
    required String bio,
  }) {
    if (currentUser.value != null) {
      final user = currentUser.value!;
      final updatedUser = UserModel(
        id: user.id,
        profileImageUrl: user.profileImageUrl,
        favoriteRecipeIds: user.favoriteRecipeIds,
        name: name,
        email: email,
        bio: bio,
      );
      currentUser.value = updatedUser;
    }
  }

  void _updateFavoriteRecipesList() {
    if (currentUser.value != null) {
      favoriteRecipes.assignAll(
        recipes
            .where(
              (recipe) =>
                  currentUser.value!.favoriteRecipeIds.contains(recipe.id),
            )
            .toList(),
      );
    }
  }
}
