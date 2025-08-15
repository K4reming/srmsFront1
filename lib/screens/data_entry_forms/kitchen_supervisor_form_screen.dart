import 'package:flutter/material.dart';

class KitchenSupervisorFormScreen extends StatefulWidget {
  const KitchenSupervisorFormScreen({super.key});

  @override
  State<KitchenSupervisorFormScreen> createState() =>
      _KitchenSupervisorFormScreenState();
}

class _KitchenSupervisorFormScreenState
    extends State<KitchenSupervisorFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();

  String _selectedSection = 'Hot Station';
  String _selectedCook = 'Ahmed Ali';

  final List<String> _sections = [
    'Hot Station',
    'Cold Station',
    'Grill',
    'Pastry',
    'Prep Area',
    'Dishwashing',
  ];

  final List<String> _cooks = [
    'Ahmed Ali',
    'Sarah Hassan',
    'Omar Farid',
    'Layla Nour',
    'Khalid Zaid',
    'Mona Salam',
    'Hassan Mahmoud',
    'Fatima Youssef',
  ];

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Assignment — Data Entry Form'),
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
                    Icon(
                      Icons.assignment_ind,
                      size: 48,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Staff Assignment',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Assign cook to kitchen section',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Section Selection
              DropdownButtonFormField<String>(
                value: _selectedSection,
                decoration: InputDecoration(
                  labelText: 'Kitchen Section',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.kitchen),
                ),
                items: _sections
                    .map(
                      (section) => DropdownMenuItem(
                        value: section,
                        child: Text(section),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _selectedSection = value!),
                validator: (value) =>
                    value == null ? 'Please select a section' : null,
              ),

              const SizedBox(height: 20),

              // Cook Selection
              DropdownButtonFormField<String>(
                value: _selectedCook,
                decoration: InputDecoration(
                  labelText: 'Cook',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
                items: _cooks
                    .map(
                      (cook) =>
                          DropdownMenuItem(value: cook, child: Text(cook)),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _selectedCook = value!),
                validator: (value) =>
                    value == null ? 'Please select a cook' : null,
              ),

              const SizedBox(height: 20),

              // Shift Information
              Text(
                'Shift Information',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Icon(Icons.schedule, color: colorScheme.primary),
                            const SizedBox(height: 8),
                            Text(
                              'Morning Shift',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '6:00 AM - 2:00 PM',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Icon(Icons.schedule, color: colorScheme.secondary),
                            const SizedBox(height: 8),
                            Text(
                              'Evening Shift',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '2:00 PM - 10:00 PM',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Notes
              TextFormField(
                controller: _notesController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Notes (Optional)',
                  hintText:
                      'Special instructions, training notes, or other remarks...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.note),
                  alignLabelWithHint: true,
                ),
              ),

              const SizedBox(height: 32),

              // Assignment Status
              Text(
                'Assignment Status',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                children: ['Active', 'Training', 'Temporary', 'Substitute'].map(
                  (status) {
                    return FilterChip(
                      label: Text(status),
                      selected: status == 'Active', // Default selection for UI
                      onSelected: (selected) {
                        // UI only - no logic
                      },
                    );
                  },
                ).toList(),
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
                      onPressed: _saveAssignment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Save Assignment'),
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

  void _saveAssignment() {
    if (_formKey.currentState?.validate() ?? false) {
      // UI only - show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '$_selectedCook assigned to $_selectedSection (UI only)',
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }
}
