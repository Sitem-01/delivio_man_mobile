import 'package:delivio_delivery_man/core/di/dependency_injection.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/features/home/ui/screens/home_screen.dart';
import 'package:delivio_delivery_man/features/localisation/logic/localisation_cubit.dart';
import 'package:delivio_delivery_man/features/localisation/ui/localisation_screen.dart';
import 'package:delivio_delivery_man/features/orders_available/logic/orders_cubit.dart';
import 'package:delivio_delivery_man/features/orders_available/ui/screens/orders_available_screen.dart';
import 'package:delivio_delivery_man/features/porfits/logic/profit_cubit.dart';
import 'package:delivio_delivery_man/features/orders_available/ui/screens/orders_interne_screen.dart';
import 'package:delivio_delivery_man/features/signup/ui/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

        return MaterialPageRoute(
          builder: (_) =>  OrderDetailsScreen(

          ),
        );

      case Routes.ordersAvailableScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<OrdersCubit>(),
            child: const OrdersAvailableScreen(),
          ),
        );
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