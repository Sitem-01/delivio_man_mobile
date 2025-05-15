import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/core/networking/dio_factory.dart';
import 'package:delivio_delivery_man/features/localisation/logic/localisation_cubit.dart';
import 'package:delivio_delivery_man/features/localisation/logic/localisation_service.dart';
import 'package:delivio_delivery_man/features/orders_available/data/repo/orders_repo.dart';
import 'package:delivio_delivery_man/features/orders_available/logic/orders_cubit.dart';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/signup/data/repo/signup_repo.dart';
import '../../features/signup/logic/signup_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  Dio dio = DioFactory.getDio();
  getIt.registerLazySingleton(() => ApiService(dio));

  // Restaurant
  getIt.registerLazySingleton(() => OrdersRepo(getIt()));
  getIt.registerLazySingleton(() => LocalisationService());
  getIt.registerFactory(() => LocalisationCubit(getIt()));
  getIt.registerFactory(() => OrdersCubit(getIt(), getIt()));
   getIt.registerLazySingleton<Dio>(() => Dio());

  // Enregistrement du repository et du cubit
  getIt.registerLazySingleton(() => SignupRepo(getIt<Dio>()));
  getIt.registerFactory(() => SignupCubit(getIt<SignupRepo>()) );
}
