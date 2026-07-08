import 'package:go_router/go_router.dart';

import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/splash_screen.dart';

class AppRouter {
  static GoRouter router(bool isLoggedIn) {
    return GoRouter(
      initialLocation: "/",

      routes: [
        GoRoute(path: "/", builder: (context, state) => const SplashScreen()),

        GoRoute(
          path: "/login",
          builder: (context, state) => const LoginScreen(),
        ),

        GoRoute(
          path: "/signup",
          builder: (context, state) => const SignupScreen(),
        ),

        GoRoute(path: "/home", builder: (context, state) => const HomeScreen()),
      ],
    );
  }
}
