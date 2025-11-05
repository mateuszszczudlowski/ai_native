import 'package:get_it/get_it.dart';
import '../services/i_api_service.dart';
import '../services/api_service_adapter.dart';
import '../repositories/product_repository.dart';
import '../services/i_ai_service.dart';
import '../services/ai_service_adapter.dart';
import '../repositories/ai_repository.dart';

final GetIt getIt = GetIt.instance;

void setupDI() {
  // Services
  getIt.registerLazySingleton<IApiService>(() => const ApiServiceAdapter());
  getIt.registerLazySingleton<IAIService>(() => const AIServiceAdapter());

  // Repositories
  getIt.registerLazySingleton<IProductRepository>(
    () => ProductRepository(api: getIt<IApiService>()),
  );
  getIt.registerLazySingleton<IAIRepository>(
    () => AIRepository(service: getIt<IAIService>()),
  );
}