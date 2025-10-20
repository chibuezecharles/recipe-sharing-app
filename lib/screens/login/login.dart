import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/controller/auth_controller.dart';
import 'package:recipe_app/controller/validator.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';
import 'package:recipe_app/utils/constants/app_images.dart';
import 'package:recipe_app/widgets/button.dart';
import 'package:recipe_app/widgets/input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());

    return Scaffold(
      backgroundColor: AppColors.white2,
      body: Stack(
        children: [
          Positioned(
            bottom: -40,
            left: -100,
            child: Image.asset(
              AppImages.jollofRice,
              width: 250,
              height: 250,
              fit: BoxFit.contain,
            ),
          ),
          SafeArea(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24),
              height: MediaQuery.of(context).size.height,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),
                      const Center(
                        child: Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Center(
                        child: Text(
                          "Hi! Welcome back, you’ve been missed",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Email',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 8),
                      CustomInputField(
                        controller: controller.emailController,
                        hintText: 'alicedfred12@gmail.com',
                        keyboardType: TextInputType.emailAddress,
                        validator: Validators.validateEmail,
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Password',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(
                        () => CustomInputField(
                          controller: controller.passwordController,
                          hintText: '********',
                          validator: Validators.validatePassword,
                          obscureText: controller.obscurePassword.value,
                          suffixIcon: IconButton(
                            icon: Icon(
                              controller.obscurePassword.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppColors.grey2,
                            ),
                            onPressed: controller.togglePassword,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () =>
                          Get.toNamed(AppRoutes.forgot),
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Obx(
                        () => ButtonWidget(
                          onPressed: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              controller.login();
                            }
                          },
                          buttonText: 'Login',
                          isLoading: controller.isLoading.value,
                          backgroundColor: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Row(
                        children: [
                          Expanded(child: Divider()),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'or continue with',
                              style: TextStyle(
                                color: AppColors.grey2,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildSocialButton(AppImages.apple, () {
                            controller.appleSignIn();
                          }),
                          const SizedBox(width: 24),
                          _buildSocialButton(AppImages.google, () {
                            controller.googleSignIn();
                          }),
                          const SizedBox(width: 24),
                          _buildSocialButton(AppImages.facebook, () {
                            controller.facebookSignIn();
                          }),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              color: AppColors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              const TextSpan(text: "Don't have an account? "),
                              TextSpan(
                                text: 'Sign Up',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => Get.toNamed('/register'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton(String imagePath, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.grey, width: 1),
        ),
        child: Image.asset(imagePath, height: 40, width: 40),
      ),
    );
  }
}