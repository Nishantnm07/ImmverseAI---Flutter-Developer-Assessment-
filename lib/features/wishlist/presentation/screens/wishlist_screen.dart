
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/domain/repositories/product_repository.dart';
import '../providers/wishlist_provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final ids = wishlist.ids.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
      ),
      body: ids.isEmpty
          ? const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border, size: 65),
            SizedBox(height: 12),
            Text('Your wishlist is empty'),
          ],
        ),
      )
          : ListView.builder(
        itemCount: ids.length,
        itemBuilder: (context, index) {
          final id = ids[index];

          return FutureBuilder<Product>(
            future: context
                .read<ProductRepository>()
                .getProduct(id),
            builder: (context, snapshot) {
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return const ListTile(
                  title: Text('Loading product...'),
                );
              }

              if (snapshot.hasError || !snapshot.hasData) {
                return ListTile(
                  title: Text('Product #$id unavailable'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => wishlist.toggle(id),
                  ),
                );
              }

              final product = snapshot.data!;

              return ListTile(
                leading: CachedNetworkImage(
                  imageUrl: product.thumbnail,
                  width: 55,
                  height: 55,
                  fit: BoxFit.cover,
                ),
                title: Text(product.title),
                subtitle: Text(
                  '\$${product.price.toStringAsFixed(2)}',
                ),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),
                  onPressed: () => wishlist.toggle(id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
