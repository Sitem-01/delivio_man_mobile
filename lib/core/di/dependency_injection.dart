import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/core/networking/dio_factory.dart';
import 'package:delivio_delivery_man/features/signup/data/repo/signup_repo.dart';
import 'package:delivio_delivery_man/features/signup/logic/signup_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/localisation/logic/localisation_cubit.dart';
import '../../features/localisation/logic/localisation_service.dart';
import '../../features/login/data/repo/login_repo.dart';
import '../../features/login/logic/login_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  Dio dio = DioFactory.getDio();
  getIt.registerLazySingleton(() => ApiService(dio));

  getIt.registerLazySingleton(() => SignupRepo(getIt()));
  getIt.registerFactory(() => SignupCubit(getIt()));

  getIt.registerLazySingleton(() => LoginRepo(getIt()));
  getIt.registerFactory(() => LoginCubit(getIt()));

  getIt.registerLazySingleton(() => LocalisationService());
  getIt.registerFactory(() => LocalisationCubit(getIt()));
}
