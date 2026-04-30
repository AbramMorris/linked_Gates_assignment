import '../../../../core/errors/error_handler.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/api_service.dart';
import '../mappers/product_mapper.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Product>> getProducts() async {
    try {
      final productModels = await remoteDataSource.fetchProducts();
      return ProductMapper.toEntityList(productModels);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }
}
