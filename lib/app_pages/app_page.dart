import 'package:get/route_manager.dart';
import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/binding/auth_binding.dart';
import 'package:recipe_app/binding/create_recipe_binding.dart';
import 'package:recipe_app/binding/onboarding_binding.dart';
import 'package:recipe_app/screens/create/create_screen.dart';
import 'package:recipe_app/screens/create/publish_recipe_sucess_screen.dart';
import 'package:recipe_app/screens/dashboard/dashboard.dart';
import 'package:recipe_app/screens/get-started/get_started_screen.dart';
import 'package:recipe_app/screens/home/home_screen.dart';
import 'package:recipe_app/screens/login/forgot_password_screen.dart';
import 'package:recipe_app/screens/login/login.dart';
import 'package:recipe_app/screens/login/verify_code_screen.dart';
import 'package:recipe_app/screens/onboarding/onboarding_screen.dart';
import 'package:recipe_app/screens/profile/profile_screen.dart';
import 'package:recipe_app/screens/register/account_verified_screen.dart';
import 'package:recipe_app/screens/register/register_screen.dart';
import 'package:recipe_app/screens/register/verification_screen.dart';
import 'package:recipe_app/screens/reset_password/reset_password.dart';
import 'package:recipe_app/screens/reset_password/reset_success.dart';
import 'package:recipe_app/screens/search/search_screen.dart';
import 'package:recipe_app/screens/splash-screen/splash_screen.dart';

class AppPages {
  static List<GetPage> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => OnboardingScreen(),
       binding: OnboardingBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.getStarted,
      page: () => GetStartedScreen(),
      binding: AuthBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.verify2,
      page: () => VerifyCodeScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.reset,
      page: () => ResetPasswordScreen(),
      binding: AuthBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.resetSuccess,
      page: () => ResetSuccessScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: '/dashboard',
      page: () => Dashboard(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.search,
      page: () => SearchScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.create,
      page: () => CreateScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => ProfileScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: AppRoutes.forgot,
      page: () => ForgotPasswordScreen(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(name: AppRoutes.verify, page: () => const VerificationScreen()),
    GetPage(name: AppRoutes.verified, page: () => const AccountVerifiedScreen()),
    GetPage(name: AppRoutes.publishSuccess, page: () => const PublishRecipeSucessScreen(),  binding: CreateRecipeBinding(),),
  ];
}


