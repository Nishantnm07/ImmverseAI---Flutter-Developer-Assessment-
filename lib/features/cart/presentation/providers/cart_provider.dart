import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../../../../core/database/hive_service.dart';
import '../../../products/domain/entities/product.dart';

class CartEntry {
  final Product product;
  int quantity;
  CartEntry(this.product, this.quantity);
  double get total => product.price * quantity;
  Map<String, dynamic> toJson() => {
        'id': product.id,
        'title': product.title,
        'description': product.description,
        'category': product.category,
        'thumbnail': product.thumbnail,
        'price': product.price,
        'rating': product.rating,
        'discountPercentage': product.discountPercentage,
        'stock': product.stock,
        'images': product.images,
        'reviews': product.reviews,
        'quantity': quantity,
      };
  factory CartEntry.fromJson(Map data) => CartEntry(
      Product.fromJson({
        ...data,
        'images': data['images'] ?? [],
        'reviews': data['reviews'] ?? []
      }),
      data['quantity'] as int? ?? 1);
}

class CartProvider extends ChangeNotifier {
  final Map<int, CartEntry> _items = {};
  List<CartEntry> get items => _items.values.toList();
  int get itemCount => _items.values.fold(0, (sum, e) => sum + e.quantity);
  double get subtotal => _items.values.fold(0, (sum, e) => sum + e.total);
  double get total => subtotal;

  Future<void> loadCart() async {
    final box = HiveService.cart;
    for (final value in box.values) {
      try {
        final entry =
            CartEntry.fromJson(Map<String, dynamic>.from(value as Map));
        _items[entry.product.id] = entry;
      } catch (_) {}
    }
    notifyListeners();
  }

  Future<void> _save() async {
    final box = HiveService.cart;
    await box.clear();
    for (final e in _items.values) {
      await box.put(e.product.id.toString(), e.toJson());
    }
  }

  Future<void> add(Product p) async {
    if (_items.containsKey(p.id)) {
      _items[p.id]!.quantity++;
    } else {
      _items[p.id] = CartEntry(p, 1);
    }
    await _save();
    notifyListeners();
  }

  Future<void> increase(int id) async {
    if (_items[id] != null) {
      _items[id]!.quantity++;
      await _save();
      notifyListeners();
    }
  }

  Future<void> decrease(int id) async {
    if (_items[id] == null) return;
    if (_items[id]!.quantity > 1) {
      _items[id]!.quantity--;
    } else {
      _items.remove(id);
    }
    await _save();
    notifyListeners();
  }

  Future<void> remove(int id) async {
    _items.remove(id);
    await _save();
    notifyListeners();
  }

  Future<void> clear() async {
    _items.clear();
    await _save();
    notifyListeners();
  }
}
