import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
            child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
              key: formKey,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.shopping_bag_outlined, size: 64),
                    const SizedBox(height: 20),
                    Text('Welcome back',
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center),
                    const SizedBox(height: 8),
                    const Text('Sign in to continue shopping',
                        textAlign: TextAlign.center),
                    const SizedBox(height: 28),
                    TextFormField(
                        controller: email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(labelText: 'Email'),
                        validator: (v) => v != null && v.contains('@')
                            ? null
                            : 'Enter a valid email'),
                    const SizedBox(height: 14),
                    TextFormField(
                        controller: password,
                        obscureText: true,
                        decoration:
                            const InputDecoration(labelText: 'Password'),
                        validator: (v) => v != null && v.length >= 4
                            ? null
                            : 'Enter at least 4 characters'),
                    const SizedBox(height: 20),
                    FilledButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context
                                .read<AuthProvider>()
                                .login(email.text.trim());
                          }
                        },
                        child: const Text('Sign in')),
                  ])),
        )),
      );
}
