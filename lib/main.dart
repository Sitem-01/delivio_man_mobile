
import 'package:delivio_delivery_man/core/di/dependency_injection.dart';
import 'package:delivio_delivery_man/core/routing/router.dart';
import 'package:flutter/material.dart';
import 'delivio_app.dart';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() {
  setupGetIt();
  runApp( DelivioApp( appRouter: AppRouter(),));
}