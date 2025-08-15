import 'package:flutter/material.dart';

class GeneralManagerFormScreen extends StatefulWidget {
  const GeneralManagerFormScreen({super.key});

  @override
  State<GeneralManagerFormScreen> createState() =>
      _GeneralManagerFormScreenState();
}

class _GeneralManagerFormScreenState extends State<GeneralManagerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();
  final _thresholdController = TextEditingController();

  String _selectedKPI = 'Revenue';
  String _formType = 'Note';

  final List<String> _kpiOptions = [
    'Revenue',
    'Orders Served',
    'Table Occupancy',
    'Staff Efficiency',
    'Customer Satisfaction',
    'Food Cost %',
    'Labor Cost %',
    'Profit Margin',
  ];

  @override
  void dispose() {
    _noteController.dispose();
    _thresholdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('KPI Management — Data Entry Form'),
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
                    Icon(Icons.analytics, size: 48, color: colorScheme.primary),
                    const SizedBox(height: 12),
                    Text(
                      'KPI Management',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Add notes or set thresholds for KPIs',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Form Type Selection
              Text(
                'Form Type',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Add Note'),
                      value: 'Note',
                      groupValue: _formType,
                      onChanged: (value) => setState(() => _formType = value!),
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Set Threshold'),
                      value: 'Threshold',
                      groupValue: _formType,
                      onChanged: (value) => setState(() => _formType = value!),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // KPI Selection
              DropdownButtonFormField<String>(
                value: _selectedKPI,
                decoration: InputDecoration(
                  labelText: 'KPI Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.trending_up),
                ),
                items: _kpiOptions
                    .map(
                      (kpi) => DropdownMenuItem(value: kpi, child: Text(kpi)),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _selectedKPI = value!),
                validator: (value) =>
                    value == null ? 'Please select a KPI' : null,
              ),

              const SizedBox(height: 20),

              // Dynamic field based on form type
              if (_formType == 'Note') ...[
                TextFormField(
                  controller: _noteController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: 'Note',
                    hintText: 'Enter your note about this KPI...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.note),
                    alignLabelWithHint: true,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Note is required';
                    }
                    return null;
                  },
                ),
              ] else ...[
                TextFormField(
                  controller: _thresholdController,
                  decoration: InputDecoration(
                    labelText: 'Threshold Value',
                    hintText: 'Enter threshold number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.flag),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Threshold value is required';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Enter a valid number';
                    }
                    return null;
                  },
                ),
              ],

              const SizedBox(height: 32),

              // Priority Level
              Text(
                'Priority Level',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                children: ['Low', 'Medium', 'High', 'Critical'].map((priority) {
                  Color priorityColor;
                  switch (priority) {
                    case 'Low':
                      priorityColor = Colors.green;
                      break;
                    case 'Medium':
                      priorityColor = Colors.orange;
                      break;
                    case 'High':
                      priorityColor = Colors.red;
                      break;
                    case 'Critical':
                      priorityColor = Colors.purple;
                      break;
                    default:
                      priorityColor = Colors.grey;
                  }

                  return FilterChip(
                    label: Text(priority),
                    selected: priority == 'Medium', // Default for UI
                    selectedColor: priorityColor.withValues(alpha: 0.2),
                    onSelected: (selected) {
                      // UI only - no logic
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 32),

              // KPI Information Card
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
                        Icon(Icons.info, color: colorScheme.primary),
                        const SizedBox(width: 8),
                        Text(
                          'KPI Information',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Selected KPI: $_selectedKPI',
                      style: theme.textTheme.bodyMedium,
                    ),
                    Text(
                      'Current Value: ${_getKPICurrentValue(_selectedKPI)}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    Text(
                      'Last Updated: Today 2:30 PM',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Notification Settings
              Text(
                'Notification Settings',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              CheckboxListTile(
                title: const Text('Email Notification'),
                subtitle: const Text('Send email when threshold is exceeded'),
                value: true, // UI only
                onChanged: (value) {
                  // UI only - no logic
                },
              ),

              CheckboxListTile(
                title: const Text('Dashboard Alert'),
                subtitle: const Text('Show alert on dashboard'),
                value: true, // UI only
                onChanged: (value) {
                  // UI only - no logic
                },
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
                      onPressed: _saveKPI,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        _formType == 'Note' ? 'Save Note' : 'Save Threshold',
                      ),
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

  String _getKPICurrentValue(String kpi) {
    switch (kpi) {
      case 'Revenue':
        return '\$12,450';
      case 'Orders Served':
        return '89';
      case 'Table Occupancy':
        return '76%';
      case 'Staff Efficiency':
        return '94%';
      case 'Customer Satisfaction':
        return '4.7/5';
      case 'Food Cost %':
        return '28%';
      case 'Labor Cost %':
        return '32%';
      case 'Profit Margin':
        return '18%';
      default:
        return 'N/A';
    }
  }

  void _saveKPI() {
    if (_formKey.currentState?.validate() ?? false) {
      final action = _formType == 'Note' ? 'note' : 'threshold';
      // UI only - show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$_selectedKPI $action saved (UI only)'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }
}
