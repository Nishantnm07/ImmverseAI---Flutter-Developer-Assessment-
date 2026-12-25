import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts(
      {int skip,
      int limit,
      String? category,
      String? search,
      String? sortBy,
      String order});
  Future<Product> getProduct(int id);
  Future<List<String>> getCategories();
}
