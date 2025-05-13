
import 'package:delivio_delivery_man/core/di/dependency_injection.dart';
import 'package:delivio_delivery_man/core/routing/router.dart';
import 'package:flutter/material.dart';
import 'core/helpers/shared_preference_helper.dart';
import 'delivio_app.dart';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesHelper().init();
  setupGetIt();
  runApp( DelivioApp( appRouter: AppRouter(),));
}