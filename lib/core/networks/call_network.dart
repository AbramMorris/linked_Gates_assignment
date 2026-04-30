import 'package:http/http.dart' as http;
import 'package:list_of_products_assignment/core/utils/const.dart';

abstract class BaseApiService {
  final Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  Uri getUri(String path) => Uri.parse('$baseUrl$path');
}