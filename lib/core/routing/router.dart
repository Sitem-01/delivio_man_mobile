import 'package:delivio_delivery_man/core/di/dependency_injection.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/features/home/ui/screens/home_screen.dart';
import 'package:delivio_delivery_man/features/signup/logic/signup_cubit.dart';
import 'package:delivio_delivery_man/features/signup/ui/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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