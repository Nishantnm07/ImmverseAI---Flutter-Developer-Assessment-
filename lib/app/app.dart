import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../features/auth/presentation/providers/auth_provider.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/products/presentation/screens/product_details_screen.dart';
import '../features/cart/presentation/screens/cart_screen.dart';
import '../features/checkout/presentation/screens/checkout_screen.dart';
import '../features/checkout/presentation/screens/order_success_screen.dart';
import '../features/wishlist/presentation/screens/wishlist_screen.dart';
import 'theme/app_theme.dart';

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {

    final auth = context.watch<AuthProvider>();

    final router = GoRouter(
      initialLocation: '/home',
      redirect: (context, state) {
        if (!auth.initialized) return null;
        final isLogin = state.matchedLocation == '/login';
        if (!auth.isLoggedIn && !isLogin) return '/login';
        if (auth.isLoggedIn && isLogin) return '/home';
        return null;
      },
      routes: [
        GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
        GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
        GoRoute(
            path: '/product/:id',
            builder: (_, state) => ProductDetailsScreen(
                productId: int.parse(state.pathParameters['id']!))),
        GoRoute(path: '/cart', builder: (_, __) => const CartScreen()),
        GoRoute(path: '/checkout', builder: (_, __) => const CheckoutScreen()),
        GoRoute(
            path: '/success', builder: (_, __) => const OrderSuccessScreen()),
        GoRoute(
          path: '/wishlist',
          builder: (_, __) => const WishlistScreen(),
        ),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Shop',
      theme: AppTheme.light,
      routerConfig: router,
    );
  }
}
