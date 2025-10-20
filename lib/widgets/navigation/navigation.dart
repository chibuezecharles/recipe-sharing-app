import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/controller/nav_controller.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';

class CustomBottomNav extends StatelessWidget {
  CustomBottomNav({super.key});

  final NavController navController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() => BottomNavigationBar(
          currentIndex: navController.selectedIndex.value,
          onTap: (index) => navController.changeTab(index),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.primary, 
          unselectedItemColor: AppColors.grey2, 
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Create'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ));
  }
}
