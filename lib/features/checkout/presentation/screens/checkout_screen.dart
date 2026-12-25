import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../providers/checkout_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final keyForm = GlobalKey<FormState>();
  final name = TextEditingController(),
      phone = TextEditingController(),
      address = TextEditingController(),
      city = TextEditingController(),
      postal = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    address.dispose();
    city.dispose();
    postal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final checkout = context.watch<CheckoutProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
          key: keyForm,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            Text('Shipping Address',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            for (final entry in [
              [name, 'Full name'],
              [phone, 'Phone number'],
              [address, 'Address'],
              [city, 'City'],
              [postal, 'Postal code']
            ])
              Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextFormField(
                      controller: entry[0] as TextEditingController,
                      decoration:
                          InputDecoration(labelText: entry[1] as String),
                      validator: (v) =>
                          v == null || v.trim().isEmpty ? 'Required' : null)),
            const SizedBox(height: 12),
            Text('Payment Method',
                style: Theme.of(context).textTheme.titleLarge),
            RadioListTile<String>(
                title: const Text('Cash on Delivery'),
                value: 'Cash on Delivery',
                groupValue: checkout.paymentMethod,
                onChanged: (v) => checkout.setPaymentMethod(v!)),
            RadioListTile<String>(
                title: const Text('Card (Mock)'),
                value: 'Card (Mock)',
                groupValue: checkout.paymentMethod,
                onChanged: (v) => checkout.setPaymentMethod(v!)),
            const Divider(),
            Text('Order Summary',
                style: Theme.of(context).textTheme.titleLarge),
            ...cart.items.map((e) => ListTile(
                dense: true,
                title: Text(e.product.title),
                subtitle: Text('Quantity: ${e.quantity}'),
                trailing: Text('\$${e.total.toStringAsFixed(2)}'))),
            ListTile(
                title: const Text('Total',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                trailing: Text('\$${cart.total.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold))),
            const SizedBox(height: 16),
            FilledButton(
                onPressed: cart.items.isEmpty
                    ? null
                    : () async {
                        if (!keyForm.currentState!.validate()) return;
                        await cart.clear();
                        if (context.mounted) context.go('/success');
                      },
                child: const Text('Place Order')),
          ])),
    );
  }
}
