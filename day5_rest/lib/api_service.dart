import 'dart:convert';
import 'package:http/http.dart' as http;
import '../product_model.dart';

class ApiService {
  Future<List<Product>> fetchProducts() async {
    final response =
    await http.get(Uri.parse('https://dummyjson.com/c/27d5-53d6-48e6-bf66'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List products = data['products'];

      return products.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}