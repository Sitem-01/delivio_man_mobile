import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/core/networking/dio_factory.dart';
import 'package:delivio_delivery_man/features/signup/data/repo/signup_repo.dart';
import 'package:delivio_delivery_man/features/signup/logic/signup_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  Dio dio = DioFactory.getDio();
  getIt.registerLazySingleton(() => ApiService(dio));

  getIt.registerLazySingleton(() => SignupRepo(getIt()));
  getIt.registerFactory(() => SignupCubit(getIt()));
}
