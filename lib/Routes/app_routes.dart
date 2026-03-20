import 'package:contently/Features/Start/OnBoarding/onboarding_view_screen.dart';
import 'package:contently/Features/Start/Splash/spllash_view_screen.dart';
import 'package:contently/Features/Start/selection/selection_view_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onBoarding = '/onBoarding';
  static const String selection = '/selection';
  static const String home = '/home';
  static const String login = '/login';
  static const String register = '/register';
  static const String dashboard = '/dashboard';

  static final routes = [
    GetPage(
      name: splash,
      page: () => const SpllashViewScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: onBoarding,
      page: () => const OnBoardingViewScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 900),
    ),
    GetPage(
      name: selection,
      page: () => const SelectionViewScreen(),
      transition: Transition.cupertino,
      // transitionDuration: const Duration(milliseconds: 900),
    ),
  ];
}
