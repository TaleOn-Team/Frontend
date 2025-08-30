import 'package:flutter/material.dart';
import 'package:hykaity/features/Auth/presentation/views/LogIn-View.dart';
import 'package:hykaity/features/Auth/presentation/views/SignUp_View.dart';
import 'package:hykaity/features/Auth/presentation/views/Verify_Email_View.dart';
import 'package:hykaity/features/Onboarding/presentation/views/Onboarding_View.dart';
import 'package:hykaity/features/Splash/presentation/view/Splash_View.dart';

Route<dynamic> onGeneratedRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(builder: (context) => SplashView());

    case OnboardingView.routeName:
      return MaterialPageRoute(builder: (context) => OnboardingView());

    case LoginView.routeName:
      return MaterialPageRoute(builder: (context) => LoginView());

    case SignupView.routeName:
      return MaterialPageRoute(builder: (context) => SignupView());

    case VerifyEmailView.routeName:
      final args = settings.arguments as Map<String, String>?;
      final userId = args?['userId'];
      final email = args?['email'];
      if (userId != null && email != null) {
        return MaterialPageRoute(
          builder: (context) => VerifyEmailView(userId: userId, email: email),
        );
      } else {
        // Handle invalid or missing arguments
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(
              child: Text('Invalid verification request'),
            ),
          ),
        );
      }

    default:
      return MaterialPageRoute(builder: (context) => Scaffold());
  }
}
