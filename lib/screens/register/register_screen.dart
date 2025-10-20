import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';
import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/controller/register_controller.dart';
import 'package:recipe_app/widgets/button.dart';
import 'package:recipe_app/widgets/input_field.dart';
import 'package:recipe_app/controller/validator.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final ctrl = Get.find<RegisterController>();
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white2,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              left: -60,
              bottom: -60,
              child: SizedBox(
                width: 250,
                height: 250,
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/jollof_rice.png',
                    fit: BoxFit.cover,
                    color: Colors.black.withOpacity(0.05),
                    colorBlendMode: BlendMode.darken,
                  ),
                ),
              ),
            ),

            // FOREGROUND CONTENT
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),

                      // Title
                      const Center(
                        child: Text(
                          'Create Account',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Center(
                        child: Text(
                          'Fill in your information below or register with your social account',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.grey2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Name
                      const Text(
                        'Name',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      CustomInputField(
                        controller: ctrl.nameCtrl,
                        hintText: 'John Doe',
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),

                      // Email
                      const Text(
                        'Email',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      CustomInputField(
                        controller: ctrl.emailCtrl,
                        hintText: 'Abcd@gmail.com',
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => Validators.validateEmail(v),
                      ),
                      const SizedBox(height: 18),

                      // Password
                      const Text(
                        'Password',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      CustomInputField(
                        controller: ctrl.passwordCtrl,
                        hintText: '********',
                        obscureText: _obscurePassword,
                        validator: (v) => Validators.validatePassword(v),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            // color: AppColors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 34),

                      // Sign Up button
                      Obx(() {
                        return ButtonWidget(
                          buttonText: 'Sign Up',
                          isLoading: ctrl.isSigningUp.value,
                          onPressed: () => ctrl.signUp(),
                        );
                      }),

                      const SizedBox(height: 28),

                      // Divider
                      Row(
                        children: const [
                          Expanded(child: Divider()),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'Or sign up with',
                              style: TextStyle(color: AppColors.grey2),
                            ),
                          ),
                          Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Social buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildSocialButton('assets/images/apple_logo.png', () {}),
                          const SizedBox(width: 24),
                          _buildSocialButton('assets/images/google_logo.png', () {}),
                          const SizedBox(width: 24),
                          _buildSocialButton('assets/images/facebook_logo.jpg', () {}),
                        ],
                      ),

                      SizedBox(height: 20,),

                      // Already have an account? Sign In
                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              color: AppColors.black,
                              fontSize: 14,
                            ),
                            children: [
                              const TextSpan(text: 'Already have an account? '),
                              TextSpan(
                                text: 'Sign in',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => Get.toNamed(AppRoutes.login),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton(String imagePath, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.grey, width: 1),
        ),
        child: Image.asset(imagePath, height: 40, width: 40),
      ),
    );
  }
}
