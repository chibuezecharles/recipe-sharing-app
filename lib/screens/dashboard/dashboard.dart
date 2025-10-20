import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/controller/nav_controller.dart';
import 'package:recipe_app/screens/create/create_screen.dart';
import 'package:recipe_app/screens/home/home_screen.dart';
import 'package:recipe_app/screens/profile/profile_screen.dart';
import 'package:recipe_app/screens/search/search_screen.dart';
import 'package:recipe_app/widgets/navigation/navigation.dart';

class Dashboard extends StatelessWidget {
  Dashboard({super.key});

  final NavController navController = Get.put(NavController());

  final List<Widget> pages = const [
    HomeScreen(),
    SearchScreen(),
    CreateScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: IndexedStack(
            index: navController.selectedIndex.value,
            children: pages,
          ),
          bottomNavigationBar: CustomBottomNav(),
        ));
  }
}
