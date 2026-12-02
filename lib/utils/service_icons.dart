import 'package:flutter/material.dart';

class ServiceIconOption {
  const ServiceIconOption({
    required this.key,
    required this.label,
    required this.icon,
  });

  final String key;
  final String label;
  final IconData icon;
}

class ServiceIcons {
  static const List<ServiceIconOption> options = [
    ServiceIconOption(
      key: 'computer',
      label: 'ICT',
      icon: Icons.computer_rounded,
    ),
    ServiceIconOption(
      key: 'print',
      label: 'Printing',
      icon: Icons.print_rounded,
    ),
    ServiceIconOption(
      key: 'bus',
      label: 'Shuttle',
      icon: Icons.directions_bus_rounded,
    ),
    ServiceIconOption(
      key: 'maintenance',
      label: 'Hostel',
      icon: Icons.handyman_rounded,
    ),
    ServiceIconOption(
      key: 'library',
      label: 'Library',
      icon: Icons.local_library_rounded,
    ),
    ServiceIconOption(
      key: 'health',
      label: 'Health',
      icon: Icons.local_hospital_rounded,
    ),
    ServiceIconOption(
      key: 'sports',
      label: 'Sports',
      icon: Icons.sports_soccer_rounded,
    ),
    ServiceIconOption(
      key: 'support',
      label: 'General',
      icon: Icons.support_agent_rounded,
    ),
  ];

  static IconData fromKey(String key) {
    for (final option in options) {
      if (option.key == key) return option.icon;
    }
    return Icons.support_agent_rounded;
  }
}
