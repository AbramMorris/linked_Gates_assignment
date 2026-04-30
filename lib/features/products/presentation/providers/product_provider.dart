import 'package:flutter/foundation.dart';
import '../../../../core/errors/error_handler.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';

class ProductProvider with ChangeNotifier {
  final GetProducts getProducts;

  ProductProvider(this.getProducts);

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;

  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await getProducts();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = ErrorHandler.getErrorMessage(e);
    }

    _isLoading = false;
    notifyListeners();
  }

  void retry() {
    fetchProducts();
  }
}
