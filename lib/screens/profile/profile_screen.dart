import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/controller/user_controller.dart';
// import 'package:recipe_app/controller/user_controller.dart';
import 'package:recipe_app/models/recipe_model.dart';
// import 'package:recipe_app/screens/home/recipe_details.dart';
import 'package:recipe_app/screens/profile/edit_profile_screen.dart';
import 'package:recipe_app/screens/profile/notification_screen.dart';
import 'package:recipe_app/screens/profile/recipe_details_page.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';
import 'package:recipe_app/widgets/recipe_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  // final UserController userController = Get.find<UserController>();
   final userController  = Get.put(UserController());

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

void _logoutFromAllDevices() {
  // Clear storage + call API for invalidating all sessions
  Get.snackbar("Logout", "Logged out from all devices");
}


void _showLogoutConfirmation() {
  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      // title: const Text("Logout"),
      title: const Center(
  child: Text(
    "Logout",
    style: TextStyle(fontWeight: FontWeight.bold),
  ),
),
      content: const Text("Are you sure you want to log out?"),
      actions: [
        OutlinedButton(
  onPressed: () {
    Get.back(); // close modal
  },
  style: OutlinedButton.styleFrom(
    side: const BorderSide(color: AppColors.red, width: 1), // thin red border
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(6), // rectangular with small radius
    ),
  ),
  child: const Text(
    "Cancel",
    style: TextStyle(
      color: AppColors.red, // red text
      fontWeight: FontWeight.w500,
    ),
  ),
),

        ElevatedButton(
  onPressed: () {
    Get.back(); // close first dialog
    _logoutFromAllDevices();
    // _showSecondConfirmation(); // open second dialog
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.primary, // your green color constant
    foregroundColor: Colors.white,    // text color
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(6), // rectangular with small rounding
    ),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), // optional
  ),
  child: const Text(
    "Yes, logout",
    style: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: Colors.white, // ensures white text
    ),
  ),
),

      ],
    ),
    barrierDismissible: false,
  );
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight + 40),
        child: Column(
          children: [
            const SizedBox(height: 40),
            AppBar(
              backgroundColor: AppColors.white,
              elevation: 0,
              foregroundColor: AppColors.black,
              title: const Text(
                'Profile',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
              ),
              centerTitle: true,
              actions: [
                PopupMenuButton<int>(
                  icon: const Icon(Icons.more_vert),
                  onSelected: (item) {
                    if (item == 0) {
                      Get.to(() => const NotificationsScreen());
                    } else if (item == 1) {
                       _showLogoutConfirmation();
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem<int>(
                      value: 0,
                      child: Row(
                        children: [
                          const Icon(
                            Icons.notifications_outlined,
                            color: AppColors.black,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: const Text(
                              'Notifications',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 16,
                                color: AppColors.black,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 12,
                            color: AppColors.black,
                          ),
                        ],
                      ),
                    ),
                    PopupMenuItem<int>(
                      value: 1,
                      child: Row(
                        children: [
                          const Icon(Icons.logout, color: AppColors.red),
                          const SizedBox(width: 8),
                          const Text(
                            'Log out',
                            style: TextStyle(
                              color: AppColors.red,
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (userController.currentUser.value == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final user = userController.currentUser.value!;

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 24),
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(user.profileImageUrl),
                ),
               
                const SizedBox(height: 24),
                Text(
                  user.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user.email,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  user.bio.isNotEmpty
                      ? user.bio
                      : 'Passionate about blending tradition with modern \ntwists in cooking.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: user.bio.isNotEmpty
                        ? AppColors.grey2
                        : AppColors.grey2,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    Get.to(() => const EditProfileScreen());
                  },
                  icon: const Icon(Icons.mode_edit_outline_outlined, size: 18),
                  label: const Text(
                    'Edit',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.black,
                    side: BorderSide(color: AppColors.grey2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                TabBar(
                  controller: _tabController,
                  labelColor: AppColors.black,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                  ),
                  unselectedLabelColor: AppColors.black,
                  indicatorColor: const Color(0xFF379237),
                  indicatorWeight: 3,
                  indicatorSize: TabBarIndicatorSize.tab,
                  tabs: [
                    Tab(
                      text: 'Recipe (${userController.createdRecipes.length})',
                    ),
                    Tab(
                      text:
                          'Favorite (${userController.favoriteRecipes.length})',
                    ),
                  ],
                ),
                _buildCurrentTabContent(),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildCurrentTabContent() {
    if (_tabController.index == 0) {
      return _buildRecipeGrid(userController.createdRecipes);
    } else {
      return _buildRecipeGrid(userController.favoriteRecipes);
    }
  }

  Widget _buildRecipeGrid(List<Recipe> recipes) {
    if (recipes.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 50.0),
        child: Center(
          child: Text(
            "No recipes to show yet.",
            style: TextStyle(color: AppColors.grey),
          ),
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.only(top: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.7,
      ),
      itemCount: recipes.length,
      // itemBuilder: (context, index) {
      //   return RecipeCard(recipe: recipes[index]);
      // },
         itemBuilder: (context, index) {
      final recipe = recipes[index];
      return GestureDetector(
        // onTap: () {
        //   Get.to(() => RecipeDetailsScreen(recipe: recipe));
        // },
        onTap: () {
  
  Get.to(() => RecipeDetailsScreen(
  recipe: recipe,
  isFromFavorites: _tabController.index == 1, // true if Favorites tab
));

},
        child: RecipeCard(recipe: recipe),
      );
    },
    );
  }
}
