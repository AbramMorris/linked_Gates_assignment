import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../../features/products/data/datasources/api_service.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/usecases/get_products.dart';
import '../../features/products/presentation/providers/product_provider.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(
    () => ProductProvider(sl()),
  );
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductService(client: sl()),
  );
  sl.registerLazySingleton(() => http.Client());
}
