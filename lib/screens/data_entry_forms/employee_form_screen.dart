import 'package:flutter/material.dart';

class EmployeeFormScreen extends StatefulWidget {
  const EmployeeFormScreen({super.key});

  @override
  State<EmployeeFormScreen> createState() => _EmployeeFormScreenState();
}

class _EmployeeFormScreenState extends State<EmployeeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  String _employeeStatus = 'active';
  DateTime _dateJoined = DateTime.now();
  String _selectedRole = 'waiter';

  final List<String> _statusOptions = [
    'active',
    'inactive',
    'on_leave',
    'terminated',
  ];

  final List<String> _roleOptions = [
    'waiter',
    'cook',
    'supervisor',
    'manager',
    'cleaner',
    'cashier',
  ];

  @override
  void initState() {
    super.initState();
    // Auto-generate employee ID
    _idController.text =
        'E-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
  }

  @override
  void dispose() {
    _idController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee Registration — Data Entry Form'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(Icons.badge, size: 48, color: colorScheme.primary),
                    const SizedBox(height: 12),
                    Text(
                      'Employee Registration',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Add new employee to the system',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Employee ID
              TextFormField(
                controller: _idController,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Employee ID',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.badge),
                  helperText: 'Auto-generated unique identifier',
                ),
              ),

              const SizedBox(height: 20),

              // Employee Name
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Full Name *',
                  hintText: 'Enter employee full name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Employee name is required';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Email and Phone
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Email *',
                        hintText: 'employee@company.com',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.email),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Email is required';
                        }
                        if (!value.contains('@')) {
                          return 'Invalid email format';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: 'Phone *',
                        hintText: '+962 7X XXX XXXX',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.phone),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Phone is required';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Employee Status and Date
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _employeeStatus,
                      decoration: InputDecoration(
                        labelText: 'Employee Status *',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.work),
                      ),
                      items: _statusOptions
                          .map(
                            (status) => DropdownMenuItem(
                              value: status,
                              child: Row(
                                children: [
                                  Icon(
                                    _getStatusIcon(status),
                                    size: 16,
                                    color: _getStatusColor(status),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    status.replaceAll('_', ' ').toUpperCase(),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => _employeeStatus = value!),
                      validator: (value) =>
                          value == null ? 'Please select status' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InkWell(
                      onTap: _selectJoinDate,
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'Date Joined',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: const Icon(Icons.calendar_today),
                        ),
                        child: Text(
                          '${_dateJoined.day}/${_dateJoined.month}/${_dateJoined.year}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Role Assignment
              Text(
                'Role Assignment',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _roleOptions.map((role) {
                  return FilterChip(
                    label: Text(role.toUpperCase()),
                    selected: role == _selectedRole,
                    selectedColor: colorScheme.primaryContainer,
                    avatar: Icon(_getRoleIcon(role), size: 16),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _selectedRole = role);
                      }
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 32),

              // Employee Benefits
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: colorScheme.outline.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.security, color: colorScheme.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Employee Benefits & Access',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    CheckboxListTile(
                      title: const Text('Health Insurance'),
                      subtitle: const Text('Company health coverage'),
                      value: true, // UI only
                      onChanged: (value) {
                        // UI only - no logic
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                    ),

                    CheckboxListTile(
                      title: const Text('System Access'),
                      subtitle: const Text('POS and management system access'),
                      value: true, // UI only
                      onChanged: (value) {
                        // UI only - no logic
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                    ),

                    CheckboxListTile(
                      title: const Text('Overtime Eligible'),
                      subtitle: const Text('Eligible for overtime pay'),
                      value: false, // UI only
                      onChanged: (value) {
                        // UI only - no logic
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _saveEmployee,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Register Employee'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'active':
        return Icons.check_circle;
      case 'inactive':
        return Icons.pause_circle;
      case 'on_leave':
        return Icons.flight_takeoff;
      case 'terminated':
        return Icons.cancel;
      default:
        return Icons.circle;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'active':
        return Colors.green;
      case 'inactive':
        return Colors.orange;
      case 'on_leave':
        return Colors.blue;
      case 'terminated':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getRoleIcon(String role) {
    switch (role) {
      case 'waiter':
        return Icons.room_service;
      case 'cook':
        return Icons.restaurant;
      case 'supervisor':
        return Icons.supervisor_account;
      case 'manager':
        return Icons.manage_accounts;
      case 'cleaner':
        return Icons.cleaning_services;
      case 'cashier':
        return Icons.point_of_sale;
      default:
        return Icons.work;
    }
  }

  void _selectJoinDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _dateJoined,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      setState(() => _dateJoined = date);
    }
  }

  void _saveEmployee() {
    if (_formKey.currentState?.validate() ?? false) {
      // UI only - show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${_nameController.text} registered successfully (UI only)',
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }
}
