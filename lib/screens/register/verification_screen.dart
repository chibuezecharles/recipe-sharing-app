import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/controller/register_controller.dart';
import 'package:recipe_app/widgets/button.dart';
import 'package:recipe_app/widgets/otp_input_field.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RegisterController ctrl = Get.find<RegisterController>();
    final email =
        Get.arguments != null ? Get.arguments['email'] as String? : null;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.black),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 18.0),
          child: Column(
            children: [
              const SizedBox(height: 8),
              const Text(
                'Verification Code',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                'Please enter the 6-digit code we sent to your email address',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.grey),
              ),
              const SizedBox(height: 24),

              OtpInputField(
                length: 6,
                onCompleted: (otp) {
                  ctrl.enteredOtp.value = otp;
                },
              ),
              const SizedBox(height: 14),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Didn't receive code? "),

                GestureDetector(
                  onTap: () => ctrl.resendCode(email),
                  child: const Text(
                    'Resend',
                    style: TextStyle(
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),

                ],
              ),
              const SizedBox(height: 20),

            Obx(() {
              return ButtonWidget(
                buttonText: 'Verify code',
                isLoading: ctrl.isVerifying.value,
                onPressed: () => ctrl.verifyOtp(),
              );
            }),

            ],
          ),
        ),
      ),
    );
  }
}