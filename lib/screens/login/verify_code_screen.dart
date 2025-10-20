import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/controller/auth_controller.dart';
import 'package:recipe_app/utils/constants/app_colors.dart';
import 'package:recipe_app/widgets/button.dart';
import 'package:recipe_app/widgets/otp_input_field.dart';

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  String _otp = '';
  final otp = ''.obs; 

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.white2,
      appBar: AppBar(
        backgroundColor: AppColors.white2,
        leading: BackButton(color: AppColors.black),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 64),
              const Text(
                'Verify Code',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Please, enter the 6-digit code sent to your \nemail address',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey2,
                ),
              ),
              const SizedBox(height: 32),
              OtpInputField(
                length: 6,
                onCompleted: (otp) {
                  setState(() {
                    _otp = otp;
                  });
                  debugPrint("OTP entered: $otp");
                },
              ),
              const SizedBox(height: 56),

              Obx(
                () => ButtonWidget(
                  onPressed: () => controller.verifyOtp(_otp),
                  buttonText: 'Verify code',
                  isLoading: controller.isLoading.value,
                  backgroundColor: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}