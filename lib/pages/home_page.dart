import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'register_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, this.onCreateAccount, this.onLogin});

  final VoidCallback? onCreateAccount;
  final VoidCallback? onLogin;

  void _openRegister(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const RegisterPage()));
  }

  void _showPlaceholder(BuildContext context, String pageName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$pageName will be connected in Step 4B.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: AppTheme.navyBlue,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        size: 52,
                        color: AppTheme.gold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'UniServe UNIMAS',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.navyBlue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Manage and explore UNIMAS campus services in one place.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: Colors.black54),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton.icon(
                    onPressed: onCreateAccount ?? () => _openRegister(context),
                    icon: const Icon(Icons.person_add_outlined),
                    label: const Text('New User Account'),
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed:
                        onLogin ??
                        () => _showPlaceholder(context, 'Login Page'),
                    icon: const Icon(Icons.login_rounded),
                    label: const Text('Login'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
