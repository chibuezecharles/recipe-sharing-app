// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:recipe_app/controller/nav_controller.dart';
// import 'package:recipe_app/data/recipe_data.dart';
// import 'package:recipe_app/models/recipe_model.dart';
// import 'package:recipe_app/utils/constants/app_colors.dart';
// import 'package:recipe_app/widgets/recipe_card.dart';


// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   String selectedCategory = "Breakfast";

//   List<String> categories = ["Breakfast", "Lunch", "Dinner", "Dessert"];

//   @override
//   Widget build(BuildContext context) {
//     final NavController navController = Get.put(NavController());

//     List<Recipe> filteredRecipes = recipes
//         .where((recipe) => recipe.category == selectedCategory)
//         .toList();

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // 👋 Greeting
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Hi! Alex 👋",
//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                         ),
//                       ),
//                       SizedBox(height: 5),
//                       Text(
//                         "What are you cooking today?",
//                         style: TextStyle(fontSize: 16, color: Colors.grey),
//                       ),
//                     ],
//                   ),
//                   IconButton(
//                     onPressed: () {},
//                     icon: const Icon(Icons.notifications_outlined),
//                   )
//                 ],
//               ),
//               const SizedBox(height: 40),

//               // 🍽️ Categories
//               SingleChildScrollView(
//   scrollDirection: Axis.horizontal,
//   child: Row(
//     children: categories.map((cat) {
//       final isSelected = cat == selectedCategory;
//       return Padding(
//         padding: const EdgeInsets.only(right: 8),
//         child: ChoiceChip(
//           label: Text(cat),
//           selected: isSelected,
//           selectedColor: AppColors.primary.withOpacity(0.2),
//           backgroundColor: Colors.grey[200], 
//           labelStyle: TextStyle(
//             color: isSelected ? AppColors.primary : AppColors.black,
//             fontWeight: FontWeight.w500,
//           ),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16), 
//             side: BorderSide(
//               color: isSelected ? AppColors.primary : Colors.transparent,
//               width: 1,
//             ),
//           ),
//           onSelected: (_) {
//             setState(() => selectedCategory = cat);
//           },
//         ),
//       );
//     }).toList(),
//   ),
// ),

//               const SizedBox(height: 20),

//               // 🍳 Recipes Grid
//               GridView.builder(
//                 itemCount: filteredRecipes.length,
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   childAspectRatio: 0.75,
//                   crossAxisSpacing: 12,
//                   mainAxisSpacing: 12,
//                 ),
//                 itemBuilder: (context, index) {
//                   final recipe = filteredRecipes[index];
//                   return RecipeCard(recipe: recipe);
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),

//     );
//   }
// }
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:recipe_app/controller/nav_controller.dart';
import 'package:recipe_app/data/recipe_data.dart';
import 'package:recipe_app/models/recipe_model.dart';
import 'package:recipe_app/screens/home/recipe_details.dart';
import 'package:recipe_app/screens/profile/notification_screen.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';
import 'package:recipe_app/widgets/recipe_card.dart';
// import 'package:recipe_app/screens/recipe_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "Breakfast";

  List<String> categories = ["Breakfast", "Lunch", "Dinner", "Dessert"];

  @override
  Widget build(BuildContext context) {
    // final NavController navController = Get.put(NavController());

    List<Recipe> filteredRecipes = recipes
        .where((recipe) => recipe.category == selectedCategory)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 👋 Greeting
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hi! Alex 👋",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "What are you cooking today?",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                  // IconButton(
                  //   onPressed: () {},
                  //   icon: const Icon(Icons.notifications_outlined),
                  // )
                  IconButton(
  onPressed: () {
    Get.to(() => const NotificationsScreen());
  },
  icon: const Icon(Icons.notifications_outlined),
)
                ],
              ),
              const SizedBox(height: 40),

              // 🍽️ Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((cat) {
                    final isSelected = cat == selectedCategory;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(cat),
                        selected: isSelected,
                        selectedColor: AppColors.primary.withOpacity(0.2),
                        backgroundColor: Colors.grey[200],
                        labelStyle: TextStyle(
                          color: isSelected ? AppColors.primary : AppColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(
                            color: isSelected ? AppColors.primary : Colors.transparent,
                            width: 1,
                          ),
                        ),
                        onSelected: (_) {
                          setState(() => selectedCategory = cat);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 20),

              // 🍳 Recipes Grid
              GridView.builder(
                itemCount: filteredRecipes.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final recipe = filteredRecipes[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(() => RecipeDetailsScreen(recipe: recipe));
                    },
                    child: RecipeCard(recipe: recipe),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
