import 'package:flutter/foundation.dart';
import '../../../../core/database/hive_service.dart';

class WishlistProvider extends ChangeNotifier {
  final Set<int> ids = {};
  Future<void> loadWishlist() async {
    ids.addAll(HiveService.wishlist.values
        .map((e) => int.tryParse(e.toString()))
        .whereType<int>());
    notifyListeners();
  }

  Future<void> toggle(int id) async {
    if (!ids.add(id)) ids.remove(id);
    await HiveService.wishlist.clear();
    for (final value in ids) {
      await HiveService.wishlist.add(value);
    }
    notifyListeners();
  }

  bool contains(int id) => ids.contains(id);
}
