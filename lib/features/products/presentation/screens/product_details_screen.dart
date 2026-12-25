import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../../wishlist/presentation/providers/wishlist_provider.dart';
import '../../../../core/widgets/status_view.dart';

class ProductDetailsScreen extends StatefulWidget {
  final int productId;
  const ProductDetailsScreen({super.key, required this.productId});
  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late Future<Product> future;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    future = context.read<ProductRepository>().getProduct(widget.productId);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Product Details')),
        body: FutureBuilder<Product>(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError || !snapshot.hasData) {
              return StatusView(
                  message: 'Unable to load product details',
                  onRetry: () => setState(() {
                        future = context
                            .read<ProductRepository>()
                            .getProduct(widget.productId);
                      }));
            }
            final p = snapshot.data!;

            return ListView(padding: const EdgeInsets.all(16), children: [
              SizedBox(
                  height: 260,
                  child: PageView(
                      children: (p.images.isEmpty ? [p.thumbnail] : p.images)
                          .map((url) => CachedNetworkImage(
                              imageUrl: url,
                              fit: BoxFit.contain,
                              placeholder: (_, __) => const Center(
                                  child: CircularProgressIndicator()),
                              errorWidget: (_, __, ___) => const Icon(
                                  Icons.image_not_supported,
                                  size: 50)))
                          .toList())),
              const SizedBox(height: 16),
              Text(p.title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Row(children: [
                Text('\$${p.price.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(width: 12),
                Text('★ ${p.rating}')
              ]),

              const SizedBox(height: 12),

              Text(p.description),

              const SizedBox(height: 16),

              Text('Specifications', style: Theme.of(context).textTheme.titleMedium),
              Text('Category: ${p.category}\nStock: ${p.stock}'),

              const SizedBox(height: 16),

              Text('Reviews', style: Theme.of(context).textTheme.titleMedium),
              Text('Rating: ${p.rating} / 5'),
              if (p.reviews.isEmpty)
                const Text('No reviews available')
              else
                ...p.reviews.map((review) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading:
                          const CircleAvatar(child: Icon(Icons.person_outline)),
                      title: Text(
                          review['reviewerName']?.toString() ?? 'Customer'),
                      subtitle: Text(review['comment']?.toString() ?? ''),
                      trailing: Text('★ ${review['rating'] ?? '-'}'),
                    )),
              const SizedBox(height: 20),
              Row(children: [
                Expanded(
                  child: Consumer<WishlistProvider>(
                    builder: (context, wishlist, child) {
                      final isWishlisted = wishlist.contains(p.id);

                      return OutlinedButton.icon(
                        onPressed: () async {
                          await wishlist.toggle(p.id);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isWishlisted
                                    ? 'Removed from wishlist'
                                    : 'Added to wishlist',
                              ),
                            ),
                          );
                        },
                        icon: Icon(
                          isWishlisted ? Icons.favorite : Icons.favorite_border,
                          color: isWishlisted ? Colors.red : null,
                        ),
                        label: Text(
                          isWishlisted ? 'Wishlisted' : 'Wishlist',
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                    child: FilledButton.icon(
                        onPressed: () {
                          context.read<CartProvider>().add(p);
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Added to cart')));
                        },
                        icon: const Icon(Icons.shopping_cart_outlined),
                        label: const Text('Add to Cart'))),
              ]),
            ]);
          },
        ),
      );
}
