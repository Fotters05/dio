import 'package:dio/dio.dart';
import '../models/product.dart';

class ProductService {
  final Dio dio;

  ProductService(this.dio);

  Future<List<Product>> getProducts() async {
    try {
      final response = await dio.get('/views/product_card');
      
      if (response.statusCode == 200) {
        final List<dynamic> productsJson = response.data;
        return productsJson.map((json) => Product.fromJson(json)).toList();
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          message: 'Failed to load products',
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
