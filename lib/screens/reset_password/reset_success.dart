import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';
import 'package:recipe_app/widgets/button.dart';

class ResetSuccessScreen extends StatelessWidget {
  const ResetSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white2,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/success.png',
                  height: 120,
                  width: 120,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 32),

                // Title
                const Text(
                  "Reset New Password",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                // Subtitle
                const Text(
                  "Your password has been reset successfully",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                ButtonWidget(
                  onPressed: () {
                    Get.offAllNamed('/login');
                  },
                  buttonText: "Continue to login",
                  backgroundColor: AppColors.primary,
                  isLoading: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
