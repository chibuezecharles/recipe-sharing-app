import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/controller/register_controller.dart';

class AuthController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final resetPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var obscurePassword = true.obs;
  var obscureConfirmPassword = true.obs;
  var isLoading = false.obs;

  void togglePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPassword() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void login() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar('Success', 'Login successful');
      Get.offAllNamed(AppRoutes.dashboard);
    });
  }

  void sendCode() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar('Success', 'Code sent to ${emailController.text}');
      Get.put(RegisterController());
      Get.toNamed(AppRoutes.verify, arguments: {'email': emailController.text});
    });
  }

  void sendCodeLogin() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar('Success', 'Code sent to ${emailController.text}');
      Get.put(RegisterController());
      Get.toNamed(AppRoutes.verify2, arguments: {'email': emailController.text});
    });
  }

  void verifyOtp(String otp) async {
    if (otp.length != 6) {
      Get.snackbar('Error', 'Please enter the complete code.');
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;

    Get.snackbar('Success', 'Code Verified!');
    Future.delayed(const Duration(seconds: 1), () {
      Get.offAllNamed(AppRoutes.reset);
    });
  }

  Future<void> resetPassword(GlobalKey<FormState> formKey) async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    final password = resetPasswordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (password != confirmPassword) {
      Get.snackbar(
        "Error",
        "Passwords do not match",
        backgroundColor: Colors.red.withOpacity(0.1),
        colorText: Colors.red,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;

    Get.snackbar(
      "Success",
      "Password reset successful!",
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );

    Get.offNamed(AppRoutes.resetSuccess);
  }

  // 🔹 Social logins
  void googleSignIn() {}
  void facebookSignIn() {}
  void appleSignIn() {}

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    resetPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}