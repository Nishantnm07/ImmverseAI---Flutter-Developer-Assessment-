import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});


  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
            child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle,
                        color: Colors.green, size: 84),

                    const SizedBox(height: 18),

                    Text('Order Successful',
                        style: Theme.of(context).textTheme.headlineMedium),

                    const SizedBox(height: 8),

                    const Text('Your order has been placed successfully.',
                        textAlign: TextAlign.center),

                    const SizedBox(height: 24),

                    FilledButton(
                        onPressed: () => context.go('/home'),
                        child: const Text('Continue Shopping')),
                  ],
                ))),
      );
}
