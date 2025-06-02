import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/core/networking/dio_factory.dart';
import 'package:delivio_delivery_man/features/localisation/logic/localisation_cubit.dart';
import 'package:delivio_delivery_man/features/localisation/logic/localisation_service.dart';
import 'package:delivio_delivery_man/features/orders_available/data/repo/orders_repo.dart';
import 'package:delivio_delivery_man/features/orders_available/logic/orders_cubit.dart';
import 'package:delivio_delivery_man/features/profile/data/repo/profile_repo.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_cubit.dart';

import 'package:delivio_delivery_man/features/porfits/data/repo/profits_repo.dart';
import 'package:delivio_delivery_man/features/porfits/logic/profit_cubit.dart';


import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';


import '../../features/localisation/logic/localisation_cubit.dart';
import '../../features/localisation/logic/localisation_service.dart';
import '../../features/login/data/repo/login_repo.dart';
import '../../features/login/logic/login_cubit.dart';
import '../../features/notifcation/data/repo/notification_repo.dart';
import '../../features/notifcation/logic/notification_cubit.dart';
import '../../features/reset_password/data/repo/reset_password_repo.dart';
import '../../features/reset_password/logic/reset_password_cubit.dart';

import '../../features/signup/data/repo/signup_repo.dart';
import '../../features/signup/logic/signup_cubit.dart';


final getIt = GetIt.instance;
Future<void> setupGetIt() async {
  // Register Dio first
  getIt.registerLazySingleton<Dio>(() => DioFactory.getDio());

  // Register API service
  getIt.registerLazySingleton(() => ApiService(getIt<Dio>()));

  // Repositories and Cubits
  getIt.registerLazySingleton(() => SignupRepo(getIt<Dio>()));
  getIt.registerFactory(() => SignupCubit(getIt()));

  getIt.registerLazySingleton(() => LoginRepo(getIt<ApiService>()));
  getIt.registerFactory(() => LoginCubit(getIt()));

  getIt.registerLazySingleton(() => LocalisationService());
  getIt.registerFactory(() => LocalisationCubit(getIt()));

  getIt.registerLazySingleton(() => ResetPasswordRepo(getIt<ApiService>()));
  getIt.registerFactory(() => ResetPasswordCubit(getIt()));


getIt.registerLazySingleton(() => NotificationRepo(getIt<ApiService>()));
  getIt.registerFactory(() => NotificationCubit(getIt()));

//orders
  getIt.registerLazySingleton(() => OrdersRepo(getIt()));
  getIt.registerFactory(() => OrdersCubit(getIt(), getIt()));

  // Profile
  getIt.registerLazySingleton(() => ProfileRepository(getIt(), getIt()));
  getIt.registerLazySingleton(() => ProfileCubit(getIt()));



  getIt.registerLazySingleton(() => ProfitsRepo(getIt<ApiService>()));
  getIt.registerFactory(() => ProfitCubit(getIt()));
}
