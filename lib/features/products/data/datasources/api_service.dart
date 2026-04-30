import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/networks/call_network.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts();
}

class ProductService extends BaseApiService implements ProductRemoteDataSource {
  final http.Client client;

  ProductService({required this.client});

  @override
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final response = await client.get(
        getUri('/products'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw ServerException('${AppStrings.serverError}: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
