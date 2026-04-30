import '../../domain/entities/product.dart';
import '../models/product_model.dart';

class ProductMapper {
  static Product toEntity(ProductModel model) {
    return Product(
      id: model.id,
      title: model.title,
      price: model.price,
      description: model.description,
      images: model.images,
      category: Category(
        id: model.category.id,
        name: model.category.name,
        image: model.category.image,
      ),
    );
  }

  static ProductModel toModel(Product entity) {
    return ProductModel(
      id: entity.id,
      title: entity.title,
      price: entity.price,
      description: entity.description,
      images: entity.images,
      category: CategoryModel(
        id: entity.category.id,
        name: entity.category.name,
        image: entity.category.image,
      ),
    );
  }

  static List<Product> toEntityList(List<ProductModel> models) {
    return models.map((e) => toEntity(e)).toList();
  }

  static List<ProductModel> toModelList(List<Product> entities) {
    return entities.map((e) => toModel(e)).toList();
  }
}
