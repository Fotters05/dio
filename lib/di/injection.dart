import 'package:get_it/get_it.dart';
import '../network/dio_client.dart';
import '../services/product_service.dart';
import '../bloc/product_bloc.dart';

final sl = GetIt.instance;

// Настройка Dependency Injection с get_it
Future<void> initDI() async {
  // BLoC
  sl.registerFactory(() => ProductBloc(sl()));

  // Services
  sl.registerLazySingleton(() => ProductService(sl()));

  // Network
  final dioClient = DioClient();
  sl.registerLazySingleton(() => dioClient.dio);
}
