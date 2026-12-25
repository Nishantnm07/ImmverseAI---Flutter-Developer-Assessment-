import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'app/app.dart';
import 'core/database/hive_service.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/repositories/product_repository.dart';
import 'features/products/data/datasources/product_remote_datasource.dart';
import 'features/products/presentation/providers/product_provider.dart';
import 'features/cart/presentation/providers/cart_provider.dart';
import 'features/wishlist/presentation/providers/wishlist_provider.dart';
import 'features/checkout/presentation/providers/checkout_provider.dart';
import 'core/network/dio_client.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await HiveService.init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final dio = DioClient.create();
  final repository = ProductRepositoryImpl(ProductRemoteDataSource(dio));
  runApp(MultiProvider(
    providers: [
      Provider<ProductRepository>.value(value: repository),
      ChangeNotifierProvider(create: (_) => AuthProvider()..loadSession()),
      ChangeNotifierProvider(create: (_) => ProductProvider(repository)..loadInitial()),
      ChangeNotifierProvider(create: (_) => CartProvider()..loadCart()),
      ChangeNotifierProvider(create: (_) => WishlistProvider()..loadWishlist()),
      ChangeNotifierProvider(create: (_) => CheckoutProvider()),
    ],
    child: const EcommerceApp(),
  ));
}
