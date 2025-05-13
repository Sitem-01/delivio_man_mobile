import 'package:delivio_delivery_man/core/di/dependency_injection.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/features/home/ui/screens/home_screen.dart';
import 'package:delivio_delivery_man/features/signup/logic/signup_cubit.dart';
import 'package:delivio_delivery_man/features/signup/ui/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/localisation/logic/localisation_cubit.dart';
import '../../features/localisation/ui/localisation_screen.dart';
import '../../features/login/logic/login_cubit.dart';
import '../../features/login/ui/screens/login_screen.dart';
import '../../features/onboarding/ui/screens/onboarding_screen.dart';

import '../../features/splashScreen/splash_screen.dart';
import '../../features/user_choice/ui/screens/user_choice_screen.dart';
import '../../features/user_choice/ui/screens/user_choice_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.signupScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<SignupCubit>(),
            child: const SignupScreen(),
          ),
        );
      
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());


      case Routes.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case Routes.onBoardingScreen:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<LoginCubit>(),
            child:  LoginScreen(),
          ),
        );

      case Routes.localisationScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<LocalisationCubit>(),
            child: const LocalisationScreen(),
          ),
        );

      case Routes.UserChoiceScreen:
        return MaterialPageRoute(builder: (_) => const UserChoiceScreen());
        
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                    child: Text('No route defined for ${settings.name}'),
                  ),
                ));
    }
  }
}