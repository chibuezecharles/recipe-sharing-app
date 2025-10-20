import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/controller/auth_controller.dart';
import 'package:recipe_app/controller/validator.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';
import 'package:recipe_app/widgets/button.dart';
import 'package:recipe_app/widgets/input_field.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  final AuthController controller = Get.put(AuthController()); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white2,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'Reset New Password',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Center(
                  child: Text(
                    "Enter a new password to gain access",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey,
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                const Text('New Password',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Obx(
                  () => CustomInputField(
                    controller: controller.resetPasswordController,
                    hintText: '********',
                    validator: Validators.validatePassword,
                    obscureText: controller.obscurePassword.value,
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.obscurePassword.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: controller.togglePassword,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                const Text('Confirm Password',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Obx(
                  () => CustomInputField(
                    controller: controller.confirmPasswordController,
                    hintText: '********',
                    validator: Validators.validatePassword,
                    obscureText: controller.obscureConfirmPassword.value,
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.obscureConfirmPassword.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: controller.toggleConfirmPassword,
                    ),
                  ),
                ),

                const SizedBox(height: 45),

                Obx(
                  () => ButtonWidget(
                    onPressed: () => controller.resetPassword(_formKey),
                    buttonText: 'Reset Password',
                    isLoading: controller.isLoading.value,
                    backgroundColor: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}