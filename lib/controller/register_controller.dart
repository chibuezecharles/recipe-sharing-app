import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/controller/validator.dart';

class RegisterController extends GetxController {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  final List<TextEditingController> otpCtrls =
      List.generate(6, (_) => TextEditingController());

  // State
  final isSigningUp = false.obs;
  final isVerifying = false.obs;
  final enteredOtp = ''.obs;
  final isResending = false.obs;

  void showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.1),
      colorText: Colors.red,
    );
  }

  void showSuccess(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.1),
      colorText: Colors.green,
    );
  }

  void resendCode(String? email) async {
  if (isResending.value) return; 
  isResending.value = true;

  try {
    await Future.delayed(const Duration(seconds: 1));

   
    Get.snackbar(
      'Resend',
      'Verification code resent to ${email ?? 'your email'}',
      snackPosition: SnackPosition.BOTTOM,
    );
  } catch (e) {
    Get.snackbar(
      'Error',
      'Failed to resend code. Try again.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.1),
      colorText: Colors.red,
    );
  } finally {
    isResending.value = false;
  }
}

  bool validateRegisterForm() {
    final name = nameCtrl.text.trim();
    final email = emailCtrl.text.trim();
    final password = passwordCtrl.text;

    if (name.isEmpty) {
      showError('Please enter your name');
      return false;
    }

    final emailError = Validators.validateEmail(email);
    if (emailError != null) {
      showError(emailError);
      return false;
    }

    final passError = Validators.validatePassword(password);
    if (passError != null) {
      showError(passError);
      return false;
    }

    return true;
  }

  Future<void> signUp() async {
    if (!validateRegisterForm()) return;

    isSigningUp.value = true;
    await Future.delayed(const Duration(seconds: 2));
    isSigningUp.value = false;

    showSuccess('Registration successful! Verification code sent.');
    Get.toNamed(AppRoutes.verify, arguments: {'email': emailCtrl.text.trim()});
  }

  String getOtpCode() {
    final otpFromEntered = enteredOtp.value.trim();
    if (otpFromEntered.isNotEmpty && otpFromEntered.length == 6) {
      return otpFromEntered;
    }

    final otpFromCtrls = otpCtrls.map((c) => c.text.trim()).join();
    return otpFromCtrls;
  }

  Future<void> verifyOtp() async {
    final otp = getOtpCode();
    if (otp.length != 6) {
      showError('Please enter the 6-digit code');
      return;
    }

    isVerifying.value = true;
    await Future.delayed(const Duration(seconds: 1));
    isVerifying.value = false;

    showSuccess('Code Verified!');
    Get.offAllNamed(AppRoutes.verified);
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    for (final c in otpCtrls) {
      c.dispose();
    }
    super.onClose();
  }
}