import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tharwat_fruits_hub/core/di/dependency_injection.dart';
import 'package:tharwat_fruits_hub/core/routes/routes.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/login_cubit/cubit/login_cubit.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/login_screen/login_screen.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/sign_up_screen/sign_up_screen.dart';
import 'package:tharwat_fruits_hub/feature/home/ui/home_screen.dart';
import 'package:tharwat_fruits_hub/feature/navigations/ui/navigations_screens.dart';
import 'package:tharwat_fruits_hub/feature/on_boarding/ui/on_boarding_screen.dart';
import 'package:tharwat_fruits_hub/feature/splash/ui/splash_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    //this arguments to be passed in any screen like this ( arguments as ClassName )
    // final arguments = settings.arguments;

    switch (settings.name) {
      case Routes.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.onBoardingScreen:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );
      case Routes.signUpScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<SignUpCubit>(),
            child: const SignUpScreen(),
          ),
        );
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case Routes.navigationScreen:
        return MaterialPageRoute(builder: (_) => const NavigationScreen());

      default:
        return null;
    }
  }
}
