import 'package:delivio_delivery_man/core/di/dependency_injection.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/features/home/ui/screens/home_screen.dart';
import 'package:delivio_delivery_man/features/localisation/logic/localisation_cubit.dart';
import 'package:delivio_delivery_man/features/localisation/ui/localisation_screen.dart';
import 'package:delivio_delivery_man/features/orders_available/logic/orders_cubit.dart';
import 'package:delivio_delivery_man/features/orders_available/ui/screens/orders_available_screen.dart';

import 'package:delivio_delivery_man/features/profile/logic/profile_cubit.dart';
import 'package:delivio_delivery_man/features/profile/ui/screens/profile_screen.dart';

import 'package:delivio_delivery_man/features/porfits/logic/profit_cubit.dart';
import 'package:delivio_delivery_man/features/orders_available/ui/screens/orders_interne_screen.dart';
import 'package:delivio_delivery_man/features/signup/ui/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/localisation/logic/localisation_cubit.dart';
import '../../features/localisation/ui/localisation_screen.dart';
import '../../features/login/logic/login_cubit.dart';
import '../../features/login/ui/screens/login_screen.dart';
import '../../features/notifcation/logic/notification_cubit.dart';
import '../../features/notifcation/ui/screens/notification_screen.dart';
import '../../features/onboarding/ui/screens/onboarding_screen.dart';

import '../../features/profile/ui/screens/update_done.dart';
import '../../features/reset_password/logic/reset_password_cubit.dart';
import '../../features/reset_password/ui/screens/code_verify_screen.dart';
import '../../features/reset_password/ui/screens/new_password_screen.dart';
import '../../features/reset_password/ui/screens/send_email_screen.dart';
import '../../features/splashScreen/splash_screen.dart';
import '../../features/user_choice/ui/screens/user_choice_screen.dart';
import '../../features/user_choice/ui/screens/user_choice_screen.dart';

import '../../features/orders_available/data/model/orders_response.dart';
import '../../features/orders_available/ui/screens/order_details_screen.dart';
import '../../features/orders_available/ui/screens/order_done.dart';

import '../../features/porfits/ui/screens/profits_screen.dart';
import '../../features/signup/logic/signup_cubit.dart';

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
      case Routes.localisationScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<LocalisationCubit>(),
            child: const LocalisationScreen(),
          ),
        );
        case Routes.orderinterne:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<OrdersCubit>(),
            child: const OrdersInterne(),
          ),
        );

      case Routes.orderDetailsScreen:
        final order = settings.arguments as Order;
        return MaterialPageRoute(
          builder: (_) => OrderDetailsScreen(order: order),
        );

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
       case Routes.editprofileScreen:
        return MaterialPageRoute(builder: (_) => const UpdateDone());  



      case Routes.sendEmaiScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ResetPasswordCubit>(),
            child: const SendEmailScreen(),
          ),
        );
      case Routes.codeVerifyScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ResetPasswordCubit>(),
            child: const CodeVerifyScreen(),
          ),
        );
      case Routes.updatePasswordScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ResetPasswordCubit>(),
            child: const NewPasswordScreen(),
          ),
        );

      case Routes.notificationScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<NotificationCubit>(),
            child: const NotificationScreen(),
          ),
        );


      case Routes.ordersAvailableScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<OrdersCubit>(),
            child: const OrdersAvailableScreen(),
          ),
        );

      
      case Routes.profileScreen:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => getIt<ProfileCubit>(),
                  child: const ProfileScreen(),
                ));

      



      case Routes.profitScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ProfitCubit>(),
            child: const ProfitsScreen(),
          ),
        );
      case Routes.attributeToMe:
        return MaterialPageRoute(
          builder: (_) => const AttributeToMeDone(),
        );
        case Routes.homeScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<OrdersCubit>(),
            child: const HomeScreen(),
          ),
        );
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