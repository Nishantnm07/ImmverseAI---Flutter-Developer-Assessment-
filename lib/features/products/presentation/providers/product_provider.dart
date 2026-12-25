import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository repository;
  ProductProvider(this.repository);

  final List<Product> products = [];
  List<String> categories = [];
  bool isLoading = false, isLoadingMore = false, hasMore = true;
  String? error;
  String? selectedCategory, searchQuery, sortBy;
  String sortOrder = 'asc';
  int _skip = 0;
  static const int _limit = 12;

  Future<void> loadInitial() async {
    isLoading = true;
    error = null;
    _skip = 0;
    hasMore = true;
    products.clear();
    notifyListeners();
    try {
      final result = await repository.getProducts(skip: 0, limit: _limit);
      products.addAll(result);
      _skip = result.length;
      hasMore = result.length == _limit;
      categories = await repository.getCategories();
    } catch (e) {
      error = _message(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMore() async {
    if (isLoadingMore || !hasMore || isLoading) return;
    isLoadingMore = true;
    notifyListeners();
    try {
      final result = await repository.getProducts(
          skip: _skip,
          limit: _limit,
          category: selectedCategory,
          search: searchQuery,
          sortBy: sortBy,
          order: sortOrder);
      products.addAll(result);
      _skip += result.length;
      hasMore = result.length == _limit;
    } catch (e) {
      error = _message(e);
    } finally {
      isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    isLoading = true;
    error = null;
    _skip = 0;
    hasMore = true;
    products.clear();
    notifyListeners();
    try {
      final result = await repository.getProducts(
          skip: 0,
          limit: _limit,
          category: selectedCategory,
          search: searchQuery,
          sortBy: sortBy,
          order: sortOrder);
      products.addAll(result);
      _skip = result.length;
      hasMore = result.length == _limit;
    } catch (e) {
      error = _message(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> applySearch(String value) async {
    searchQuery = value.trim().isEmpty ? null : value.trim();
    await refresh();
  }

  Future<void> applyCategory(String? value) async {
    selectedCategory = value;
    await refresh();
  }

  Future<void> applySort(String? value) async {
    sortBy = value;
    await refresh();
  }

  String _message(Object e) {
    if (e is DioException) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'API request timed out. Please try again.';
        case DioExceptionType.connectionError:
          return 'No internet connection. Check your network and try again.';
        case DioExceptionType.badResponse:
          return 'The server returned an invalid response.';
        default:
          return 'Unable to load data. Please try again.';
      }
    }
    if (e is FormatException) {
      return 'Invalid response received from the server.';
    }
    return 'Unable to load data. Please try again.';
  }
}
