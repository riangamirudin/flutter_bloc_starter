import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/api_client.dart';
import '../../features/example/data/datasources/example_remote_data_source.dart';
import '../../features/example/data/datasources/example_local_data_source.dart';
import '../../features/example/data/repositories/example_repository_impl.dart';
import '../../features/example/domain/repositories/example_repository.dart';

final getIt = GetIt.instance;

/// Initialize dependency injection
Future<void> configureDependencies() async {
  // Register core dependencies
  getIt.registerLazySingleton<ApiClient>(() => ApiClient());
  
  // Register SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Register data sources
  getIt.registerLazySingleton<ExampleRemoteDataSource>(
    () => ExampleRemoteDataSourceImpl(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<ExampleLocalDataSource>(
    () => ExampleLocalDataSourceImpl(getIt<SharedPreferences>()),
  );

  // Register repository
  getIt.registerLazySingleton<ExampleRepository>(
    () => ExampleRepositoryImpl(
      getIt<ExampleRemoteDataSource>(),
      getIt<ExampleLocalDataSource>(),
    ),
  );

  // Register use cases manually (akan di-generate oleh injectable setelah build_runner)
  // Setelah run build_runner, uncomment baris berikut dan hapus registrasi manual:
  // getIt.init();
}

