
import 'package:delivio_delivery_man/core/di/dependency_injection.dart';
import 'package:delivio_delivery_man/core/routing/router.dart';
import 'package:delivio_delivery_man/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/helpers/shared_preference_helper.dart';
import 'core/networking/firebase_notification.dart';
import 'delivio_app.dart';
import 'features/notifcation/logic/notification_counter.dart';
import 'features/porfits/logic/profit_cubit.dart';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final notificationCounterCubit = NotificationCounterCubit();
  await FirebaseNotification(notificationCounterCubit).initializeNotification();
  await SharedPreferencesHelper().init();
  await setupGetIt();

  runApp(
    BlocProvider.value(
      value: notificationCounterCubit,
      child: DelivioApp(appRouter: AppRouter()),
    ),
  );
}

