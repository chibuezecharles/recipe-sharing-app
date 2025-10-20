// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:recipe_app/app_routes/app_route.dart';
// import 'package:recipe_app/widgets/button.dart';

// class AccountVerifiedScreen extends StatelessWidget {
//   const AccountVerifiedScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 36.0),
//           child: Column(
//             children: [
//               const SizedBox(height: 40),
//               Container(
//                 width: 140,
//                 height: 140,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   shape: BoxShape.circle,
//                   border:
//                       Border.all(color: const Color(0xFF018E42), width: 6),
//                 ),
//                 child: const Center(
//                   child: Icon(Icons.check, size: 80, color: Color(0xFF018E42)),
//                 ),
//               ),
//               const SizedBox(height: 28),
//               const Text('Account verified!',
//                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
//               const SizedBox(height: 8),
//               const Text(
//                 'Your account has been successfully verified.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(color: Colors.grey),
//               ),
//               const SizedBox(height: 36),

//               ButtonWidget(
//                 buttonText: 'Continue to login',
//                 isLoading: false,
//                 onPressed: () => Get.offAllNamed(AppRoutes.login),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_app/app_routes/app_route.dart';
import 'package:recipe_app/widgets/button.dart';

class AccountVerifiedScreen extends StatelessWidget {
  const AccountVerifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = Get.arguments != null ? Get.arguments['email'] as String? : null;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 36.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF018E42), width: 6),
                ),
                child: const Center(
                  child: Icon(Icons.check, size: 80, color: Color(0xFF018E42)),
                ),
              ),
              const SizedBox(height: 28),
              const Text('Account verified!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              if (email != null && email.isNotEmpty)
                Text(
                  'Your account ($email) has been successfully verified.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey),
                )
              else
                const Text(
                  'Your account has been successfully verified.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              const SizedBox(height: 36),

              ButtonWidget(
                buttonText: 'Continue to login',
                isLoading: false,
                onPressed: () => Get.offAllNamed(AppRoutes.login),
              ),
            ],
          ),
        ),
      ),
    );
  }
}