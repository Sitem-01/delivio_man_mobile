
import 'package:delivio_delivery_man/core/di/dependency_injection.dart';
import 'package:delivio_delivery_man/core/routing/router.dart';
import 'package:flutter/material.dart';
import 'delivio_app.dart';
import 'package:delivio_delivery_man/core/helpers/shared_preference_helper.dart';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  setupGetIt();
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesHelper().init();
  runApp( DelivioApp( appRouter: AppRouter(),));
}