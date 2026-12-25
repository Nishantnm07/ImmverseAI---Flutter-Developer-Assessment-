import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';

class ProductRemoteDataSource {
  final Dio dio;
  ProductRemoteDataSource(this.dio);

  Future<Map<String, dynamic>> getProducts(
      {int skip = 0,
      int limit = 12,
      String? category,
      String? search,
      String? sortBy,
      String order = 'asc'}) async {
    Response response;
    if (search != null && search.isNotEmpty) {
      response = await dio.get('${ApiConstants.products}/search',
          queryParameters: {'q': search, 'limit': limit, 'skip': skip});
    } else if (category != null && category.isNotEmpty) {
      response = await dio.get(
          '/products/category/${Uri.encodeComponent(category)}',
          queryParameters: {'limit': limit, 'skip': skip});
    } else {
      response = await dio.get(ApiConstants.products, queryParameters: {
        'limit': limit,
        'skip': skip,
        if (sortBy != null) 'sortBy': sortBy,
        'order': order,
      });
    }
    final data = response.data;
    if (data is! Map<String, dynamic> || data['products'] is! List) {
      throw const FormatException('Invalid product response');
    }
    return data;
  }

  Future<Map<String, dynamic>> getProduct(int id) async {
    final response = await dio.get('${ApiConstants.products}/$id');
    if (response.data is! Map<String, dynamic>) {
      throw const FormatException('Invalid product response');
    }
    return response.data as Map<String, dynamic>;
  }

  Future<List<String>> getCategories() async {
    final response = await dio.get(ApiConstants.categories);
    if (response.data is! List) {
      throw const FormatException('Invalid category response');
    }
    return (response.data as List).map((e) {
      if (e is Map) return e['slug'].toString();
      return e.toString();
    }).toList();
  }
}
