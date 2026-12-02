import 'package:flutter/material.dart';

import '../models/campus_service.dart';
import '../theme/app_theme.dart';
import '../utils/service_icons.dart';

class ServiceFormResult {
  const ServiceFormResult({
    required this.title,
    required this.description,
    required this.iconKey,
  });

  final String title;
  final String description;
  final String iconKey;
}

class ServiceFormDialog extends StatefulWidget {
  const ServiceFormDialog({super.key, this.existingService});

  final CampusService? existingService;

  @override
  State<ServiceFormDialog> createState() => _ServiceFormDialogState();
}

class _ServiceFormDialogState extends State<ServiceFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late String _selectedIconKey;

  bool get _isEditing => widget.existingService != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.existingService?.title ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.existingService?.description ?? '',
    );
    _selectedIconKey = widget.existingService?.iconKey ?? 'computer';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.of(context).pop(
      ServiceFormResult(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        iconKey: _selectedIconKey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEditing ? 'Edit Service' : 'Add New Service'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Service Title',
                  hintText: 'e.g., ICT Helpdesk',
                ),
                validator: (value) {
                  if ((value ?? '').trim().isEmpty) {
                    return 'Service title is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Brief details about this campus service',
                ),
                validator: (value) {
                  if ((value ?? '').trim().isEmpty) {
                    return 'Description is required.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Select Icon',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppTheme.navyBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ServiceIcons.options.map((option) {
                  final isSelected = _selectedIconKey == option.key;
                  return ChoiceChip(
                    label: Text(option.label),
                    avatar: Icon(
                      option.icon,
                      size: 18,
                      color: isSelected ? Colors.white : AppTheme.navyBlue,
                    ),
                    selected: isSelected,
                    selectedColor: AppTheme.navyBlue,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppTheme.navyBlue,
                    ),
                    onSelected: (_) {
                      setState(() => _selectedIconKey = option.key);
                    },
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(_isEditing ? 'Update' : 'Save'),
        ),
      ],
    );
  }
}
