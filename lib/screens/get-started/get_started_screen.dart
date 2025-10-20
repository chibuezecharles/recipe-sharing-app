import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/utils/constants/app_images.dart';
import 'package:recipe_app/utils/constants/app_textstyles.dart';
import 'package:recipe_app/widgets/button.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppImages.getStarted),
          fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(16),
            ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
                Image.asset(AppImages.logo),
              SizedBox(height: 16),
              Text("RecipeHub",
              style: AppTextStyles.appTitle,
              ),
              SizedBox(height: 5),
              Text(
                "Discover a world of flavors with RecipeHub",
              style: AppTextStyles.hb,
              textAlign: TextAlign.center
              ),
              SizedBox(height: 20),
                ButtonWidget(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.register);
                  },
                  isLoading: false,
                  buttonText: 'Create an account',
                ),
                SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    text: "Already have an account? ",
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                    children: [
                      TextSpan(
                        text: "Sign In",
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.w900,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushNamed(context, AppRoutes.login);
                          },
                      ),
                    ],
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