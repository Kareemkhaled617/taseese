import 'package:get_it/get_it.dart';

// Core
import 'core/network/api_client.dart';
import 'core/services/device_info_service.dart';
import 'core/services/network_service.dart';
import 'core/services/storage_service.dart';
// Auth
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
// Home
import 'features/home/data/repositories/home_repository_impl.dart';
import 'features/home/domain/repositories/home_repository.dart';
import 'features/home/domain/usecases/get_classrooms.dart';
import 'features/home/domain/usecases/get_paths.dart';
import 'features/home/domain/usecases/get_stages.dart';
import 'features/home/domain/usecases/get_systems.dart';
import 'features/home/domain/usecases/get_terms.dart';
import 'features/home/presentation/bloc/home_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ------------------------
  // Core
  // ------------------------
  sl.registerLazySingleton(() => NetworkService());
  sl.registerLazySingleton(() => DeviceInfoService());
  sl.registerLazySingleton(() => StorageService());

  sl.registerLazySingleton(
    () => ApiClient(
      networkService: sl(),
      deviceInfoService: sl(),
      storageService: sl(),
    ),
  );

  // ------------------------
  // Auth
  // ------------------------
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerFactory(() => AuthBloc(sl(), sl()));

  // ------------------------
  // Home
  // ------------------------
  sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(sl()));

  sl.registerLazySingleton(() => GetSystems(sl()));
  sl.registerLazySingleton(() => GetStages(sl()));
  sl.registerLazySingleton(() => GetClassrooms(sl()));
  sl.registerLazySingleton(() => GetTerms(sl()));
  sl.registerLazySingleton(() => GetPaths(sl()));

  sl.registerFactory(
    () => HomeBloc(
      getSystems: sl(),
      getStages: sl(),
      getClassrooms: sl(),
      getTerms: sl(),
      getPaths: sl(),
    ),
  );
}
