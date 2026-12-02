import 'package:flutter/material.dart';

import '../models/campus_service.dart';
import '../services/auth_service.dart';
import '../services/service_repository.dart';
import '../theme/app_theme.dart';
import '../utils/service_icons.dart';
import '../widgets/service_form_dialog.dart';
import 'auth_gate.dart';

class ServicePage extends StatefulWidget {
  const ServicePage({super.key, this.authService, this.serviceRepository});

  final AuthService? authService;
  final ServiceRepository? serviceRepository;

  @override
  State<ServicePage> createState() => _ServicePageState();
}

class _ServicePageState extends State<ServicePage> {
  late final AuthService _authService;
  late final ServiceRepository _repository;

  @override
  void initState() {
    super.initState();
    _authService = widget.authService ?? AuthService();
    _repository = widget.serviceRepository ?? ServiceRepository();
  }

  void _showMessage(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green,
      ),
    );
  }

  Future<void> _handleAddService() async {
    final result = await showDialog<ServiceFormResult>(
      context: context,
      builder: (_) => const ServiceFormDialog(),
    );
    if (result == null) return;

    try {
      await _repository.addService(
        title: result.title,
        description: result.description,
        iconKey: result.iconKey,
      );
      _showMessage('Service added successfully.');
    } catch (_) {
      _showMessage('Failed to add service. Please try again.', isError: true);
    }
  }

  Future<void> _handleEditService(CampusService service) async {
    final result = await showDialog<ServiceFormResult>(
      context: context,
      builder: (_) => ServiceFormDialog(existingService: service),
    );
    if (result == null) return;

    try {
      await _repository.updateService(
        id: service.id,
        title: result.title,
        description: result.description,
        iconKey: result.iconKey,
      );
      _showMessage('Service updated successfully.');
    } catch (_) {
      _showMessage(
        'Failed to update service. Please try again.',
        isError: true,
      );
    }
  }

  Future<void> _handleDeleteService(CampusService service) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Service'),
        content: Text('Are you sure you want to delete "${service.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await _repository.deleteService(service.id);
      _showMessage('Service deleted.');
    } catch (_) {
      _showMessage(
        'Failed to delete service. Please try again.',
        isError: true,
      );
    }
  }

  Future<void> _handleLogout() async {
    await _authService.logout();

    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthGate()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final userEmail = _authService.currentUser?.email ?? 'UNIMAS User';

    return Scaffold(
      appBar: AppBar(
        title: const Text('UNIMAS Services'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: _handleLogout,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppTheme.navyBlue.withValues(alpha: 0.08),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                const Icon(
                  Icons.account_circle_outlined,
                  size: 20,
                  color: AppTheme.navyBlue,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Signed in as $userEmail',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.navyBlue,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<List<CampusService>>(
              stream: _repository.watchServices(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Unable to load services. Check your connection or Firestore rules.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                final services = snapshot.data ?? const <CampusService>[];
                if (services.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.inbox_outlined,
                            size: 64,
                            color: AppTheme.navyBlue.withValues(alpha: 0.4),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No campus services yet',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Tap the + button below to add your first UNIMAS service.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                  itemCount: services.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final service = services[index];
                    return Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.navyBlue,
                          foregroundColor: AppTheme.gold,
                          child: Icon(ServiceIcons.fromKey(service.iconKey)),
                        ),
                        title: Text(
                          service.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(service.description),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: () => _handleEditService(service),
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: AppTheme.navyBlue,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Delete',
                              onPressed: () => _handleDeleteService(service),
                              icon: Icon(
                                Icons.delete_outline,
                                color: Colors.red.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _handleAddService,
        backgroundColor: AppTheme.navyBlue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Service'),
      ),
    );
  }
}
