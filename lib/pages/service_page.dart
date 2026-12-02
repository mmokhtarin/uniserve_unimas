import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'auth_gate.dart';

class ServicePage extends StatelessWidget {
  const ServicePage({super.key, this.authService});

  final AuthService? authService;

  Future<void> _handleLogout(BuildContext context) async {
    final service = authService ?? AuthService();
    await service.logout();

    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthGate()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final userEmail = (authService ?? AuthService()).currentUser?.email ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('UNIMAS Services'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () => _handleLogout(context),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Logged in as:\n$userEmail\n\nCRUD Service list will be added in Step 5.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
