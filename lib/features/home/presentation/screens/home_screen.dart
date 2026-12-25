import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../products/presentation/providers/product_provider.dart';
import '../../../products/domain/entities/product.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../../../core/widgets/status_view.dart';
import '../../../../core/widgets/product_loading_skeleton.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../wishlist/presentation/providers/wishlist_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final search = TextEditingController();
  final scroll = ScrollController();
  @override
  void initState() {
    super.initState();
    scroll.addListener(() {
      if (scroll.position.pixels >= scroll.position.maxScrollExtent - 250) {
        context.read<ProductProvider>().loadMore();
      }
    });
  }

  @override
  void dispose() {
    search.dispose();
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Shop'), actions: [
        IconButton(
          onPressed: () => context.push('/wishlist'),
          icon: Badge(
            label: Text(
              '${context.watch<WishlistProvider>().ids.length}',
            ),
            child: const Icon(Icons.favorite_border),
          ),
        ),
        IconButton(
            onPressed: () => context.push('/cart'),
            icon: Badge(
                label: Text('${context.watch<CartProvider>().itemCount}'),
                child: const Icon(Icons.shopping_cart_outlined))),
        IconButton(
            onPressed: () => context.read<AuthProvider>().logout(),
            icon: const Icon(Icons.logout)),
      ]),
      body: RefreshIndicator(
          onRefresh: provider.refresh,
          child: CustomScrollView(controller: scroll, slivers: [
            SliverToBoxAdapter(
                child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: TextField(
                        controller: search,
                        onSubmitted: provider.applySearch,
                        decoration: InputDecoration(
                            hintText: 'Search products',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () {
                                  search.clear();
                                  provider.applySearch('');
                                }))))),
            SliverToBoxAdapter(
                child: SizedBox(
                    height: 46,
                    child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        children: [
                          Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: ChoiceChip(
                                  label: const Text('All'),
                                  selected: provider.selectedCategory == null,
                                  onSelected: (_) =>
                                      provider.applyCategory(null))),
                          ...provider.categories.map((c) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: ChoiceChip(
                                  label: Text(c.replaceAll('-', ' ')),
                                  selected: provider.selectedCategory == c,
                                  onSelected: (_) =>
                                      provider.applyCategory(c)))),
                        ]))),
            SliverToBoxAdapter(
                child: SizedBox(
                    height: 150,
                    child: PageView(
                      children: (provider.products.take(3).toList().isEmpty
                              ? <Product>[]
                              : provider.products.take(3).toList())
                          .map((product) => Container(
                                margin:
                                    const EdgeInsets.fromLTRB(16, 14, 16, 10),
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primaryContainer,
                                    borderRadius: BorderRadius.circular(16)),
                                child: Stack(fit: StackFit.expand, children: [
                                  CachedNetworkImage(
                                      imageUrl: product.thumbnail,
                                      fit: BoxFit.cover,
                                      errorWidget: (_, __, ___) =>
                                          const SizedBox()),
                                  Container(
                                      color: Colors.black.withOpacity(.42)),
                                  Padding(
                                      padding: const EdgeInsets.all(18),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: SizedBox(
                                            width: 210,
                                            child: Text(product.title,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 21,
                                                    fontWeight:
                                                        FontWeight.bold))),
                                      )),
                                ]),
                              ))
                          .toList(),
                    ))),
            SliverToBoxAdapter(
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Products',
                              style: Theme.of(context).textTheme.titleLarge),
                          DropdownButton<String>(
                              value: provider.sortBy,
                              hint: const Text('Sort'),
                              items: const [
                                DropdownMenuItem(
                                    value: 'price', child: Text('Price')),
                                DropdownMenuItem(
                                    value: 'title', child: Text('Name')),
                                DropdownMenuItem(
                                    value: 'rating', child: Text('Rating'))
                              ],
                              onChanged: provider.applySort),
                        ]))),
            if (provider.isLoading && provider.products.isEmpty)
              const ProductLoadingSkeleton()
            else if (provider.error != null && provider.products.isEmpty)
              SliverFillRemaining(
                  child: StatusView(
                      message: provider.error!, onRetry: provider.loadInitial))
            else if (provider.products.isEmpty)
              const SliverFillRemaining(
                  child: StatusView(message: 'No products found'))
            else
              SliverPadding(
                  padding: const EdgeInsets.all(12),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final p = provider.products[index];
                      return _ProductCard(product: p);
                    }, childCount: provider.products.length),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: .68,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10),
                  )),
            if (provider.isLoadingMore)
              const SliverToBoxAdapter(
                  child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()))),
          ])),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;
  const _ProductCard({required this.product});
  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => context.push('/product/${product.id}'),
        child: Card(
            clipBehavior: Clip.antiAlias,
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                  child: Stack(fit: StackFit.expand, children: [
                CachedNetworkImage(
                    imageUrl: product.thumbnail,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => const Center(
                        child: CircularProgressIndicator(strokeWidth: 2)),
                    errorWidget: (_, __, ___) =>
                        const Icon(Icons.image_not_supported)),
                if (product.discountPercentage > 0)
                  Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(6)),
                          child: Text(
                              '${product.discountPercentage.toStringAsFixed(0)}% OFF',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 10)))),
              ])),
              Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style:
                                const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 5),
                        Row(children: [
                          Text('\$${product.price.toStringAsFixed(2)}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          const Spacer(),
                          const Icon(Icons.star, size: 14, color: Colors.amber),
                          Text('${product.rating}',
                              style: const TextStyle(fontSize: 12))
                        ]),
                      ])),
            ])),
      );
}
