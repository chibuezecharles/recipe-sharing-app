import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/data/notification_data.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white2,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight + 29),
        child: Column(
          children: [
            const SizedBox(height: 29),
            AppBar(
              backgroundColor: AppColors.white2,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.black),
                onPressed: () => Get.back(),
              ),
              title: const Text(
                'Notifications',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              centerTitle: true,
            ),
          ],
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.only(top: 29),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Container(
            decoration: BoxDecoration(color: notification.backgroundColor),
            child: ListTile(
              leading: Text(
                notification.icon,
                style: const TextStyle(fontSize: 20),
              ),
              title: Text(
                notification.text,
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 24),
      ),
    );
  }
}
