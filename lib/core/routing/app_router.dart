import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:groceries_app/core/routing/routes.dart';
import 'package:groceries_app/features/auth/forget_password/ui/forget_password.dart';
import 'package:groceries_app/features/home/ui/home_screen.dart';
import 'package:groceries_app/features/auth/login/ui/login_screen.dart';
import 'package:groceries_app/features/home/ui/widgets/details_product.dart';
import 'package:groceries_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:groceries_app/features/auth/signup/ui/sign_up_screen.dart';
import 'package:groceries_app/features/splash/ui/splash_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    // ignore: unused_local_variable
// Todo: implement the routes
    switch (settings.name) {
      // onBoarding screen
      case Routes.onBoardingScreen:
        return MaterialPageRoute(
          builder: (_) => const OnBoardingScreen(),
        );

      // Splash screen
      case Routes.splashScreen:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );

      // Login screen
      case Routes.signInScreen:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );
      // Sign Up screen
      case Routes.signUpScreen:
        return MaterialPageRoute(
          builder: (_) => const SignUpScreen(),
        );
      // Home Screen
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());
// Forget Password Screen
      case Routes.forgetPasswordScreen:
        return MaterialPageRoute(
          builder: (_) => const ForgetPasswordScreen(),
        );
      // Details Product Screen
      case Routes.detailsProductScreen:
        return MaterialPageRoute(
          builder: (_) => const DetailsProduct(),
        );

      default:
        return null;
    }
  }
}
