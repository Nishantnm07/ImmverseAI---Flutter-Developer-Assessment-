import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const cartBoxName = 'cart';
  static const wishlistBoxName = 'wishlist';

  static Future<void> init() async {
    await Hive.openBox('session');
    await Hive.openBox(cartBoxName);
    await Hive.openBox(wishlistBoxName);
  }

  static Box get session => Hive.box('session');
  static Box get cart => Hive.box(cartBoxName);
  static Box get wishlist => Hive.box(wishlistBoxName);
}
