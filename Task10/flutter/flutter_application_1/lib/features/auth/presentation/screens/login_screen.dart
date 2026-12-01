import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/ui/app_button.dart';
import '../widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вход')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const LoginForm(),
            const SizedBox(height: 16),
            AppButton(
              label: 'Войти',
              onPressed: () => context.goNamed('catalog'),
            ),
          ],
        ),
      ),
    );
  }
}