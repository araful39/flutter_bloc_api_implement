import 'package:flutter_bloc_api_app/core/bloc/network_bloc.dart';
import 'package:flutter_bloc_api_app/core/network/network_info.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';

import 'core/network/api_client.dart';
import 'core/storage/local_storage.dart';
import 'features/auth/data/repositories/auth_repository.dart';
import 'features/auth/data/services/auth_api_service.dart';

final sl = GetIt.instance;

Future<void> setupInjection() async {
  sl.registerLazySingleton<LocalStorage>(() => LocalStorage());

  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(localStorage: sl<LocalStorage>()),
  );

  sl.registerFactory(() => NetworkBloc(networkInfo: sl()));

  sl.registerLazySingleton<AuthApiService>(
    () => AuthApiService(apiClient: sl<ApiClient>()),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      apiService: sl<AuthApiService>(),
      localStorage: sl<LocalStorage>(),
    ),
  );

  sl.registerFactory<AuthBloc>(
    () => AuthBloc(repository: sl<AuthRepository>()),
  );
}