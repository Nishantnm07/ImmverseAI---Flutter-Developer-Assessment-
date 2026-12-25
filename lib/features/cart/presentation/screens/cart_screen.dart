import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(children: [
              Expanded(
                  child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: cart.items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = cart.items[index];
                        final p = item.product;
                        return Card(
                            child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Row(children: [
                                  ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: CachedNetworkImage(
                                          imageUrl: p.thumbnail,
                                          width: 76,
                                          height: 76,
                                          fit: BoxFit.cover)),
                                  const SizedBox(width: 12),
                                  Expanded(
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                        Text(p.title,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w600)),
                                        Text('\$${p.price.toStringAsFixed(2)}'),
                                        Row(children: [
                                          IconButton(
                                              onPressed: () =>
                                                  cart.decrease(p.id),
                                              icon: const Icon(
                                                  Icons.remove_circle_outline)),
                                          Text('${item.quantity}'),
                                          IconButton(
                                              onPressed: () =>
                                                  cart.increase(p.id),
                                              icon: const Icon(
                                                  Icons.add_circle_outline)),
                                        ]),
                                      ])),
                                  IconButton(
                                      onPressed: () => cart.remove(p.id),
                                      icon: const Icon(Icons.delete_outline)),
                                ])));
                      })),
              SafeArea(
                  child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(children: [
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Subtotal'),
                              Text('\$${cart.subtotal.toStringAsFixed(2)}')
                            ]),
                        const SizedBox(height: 6),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Total',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Text('\$${cart.total.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                            ]),
                        const SizedBox(height: 12),
                        SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                                onPressed: () => context.push('/checkout'),
                                child: const Text('Proceed to Checkout'))),
                      ]))),
            ]),
    );
  }
}
