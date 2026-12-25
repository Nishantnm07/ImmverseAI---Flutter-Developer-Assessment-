import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remote;
  ProductRepositoryImpl(this.remote);

  @override
  Future<List<Product>> getProducts(
      {int skip = 0,
      int limit = 12,
      String? category,
      String? search,
      String? sortBy,
      String order = 'asc'}) async {
    final data = await remote.getProducts(
        skip: skip,
        limit: limit,
        category: category,
        search: search,
        sortBy: sortBy,
        order: order);
    return (data['products'] as List)
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Product> getProduct(int id) async =>
      Product.fromJson(await remote.getProduct(id));

  @override
  Future<List<String>> getCategories() => remote.getCategories();
}
