import 'package:dw/Routes/route_name.dart';
import 'package:dw/View/home_screen.dart';
import 'package:get/get.dart';
import 'package:dw/View/project_screen.dart';
import 'package:dw/View/splash_screen.dart';
import 'package:dw/View/term&condition_screen.dart';

class RouteGenerator {
  static getRoute() => [
        //Splash Screen
        GetPage(
          name: RouteName.splashScreen,
          page: () => const SplashScreen(),
          transition: Transition.leftToRightWithFade,
          transitionDuration: const Duration(milliseconds: 1),
        ),

        //Splash Screen
        GetPage(
          name: RouteName.splashScreen,
          page: () => const SplashScreen(),
          transition: Transition.leftToRightWithFade,
          transitionDuration: const Duration(milliseconds: 1),
        ),

        //Splash Screen
        GetPage(
          name: RouteName.homeScreen,
          page: () => const HomeScreen(),
          transition: Transition.leftToRightWithFade,
          transitionDuration: const Duration(milliseconds: 1),
        ),

        //Splash Screen
        GetPage(
          name: RouteName.profileScreen,
          page: () => const ProjectScreen(),
          transition: Transition.leftToRightWithFade,
          transitionDuration: const Duration(milliseconds: 1),
        ),

        //Splash Screen
        GetPage(
          name: RouteName.termCondition,
          page: () => const TermAndConditionScreen(),
          transition: Transition.leftToRightWithFade,
          transitionDuration: const Duration(milliseconds: 1),
        ),
      ];
}
