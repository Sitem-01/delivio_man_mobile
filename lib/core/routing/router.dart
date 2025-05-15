import 'package:delivio_delivery_man/core/di/dependency_injection.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/features/localisation/logic/localisation_cubit.dart';
import 'package:delivio_delivery_man/features/localisation/ui/localisation_screen.dart';
import 'package:delivio_delivery_man/features/orders_available/logic/orders_cubit.dart';
import 'package:delivio_delivery_man/features/orders_available/ui/screens/orders_available_screen.dart';
import 'package:delivio_delivery_man/features/porfits/logic/profit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/porfits/ui/screens/profits_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      
      
      

      case Routes.localisationScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<LocalisationCubit>(),
            child: const LocalisationScreen(),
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