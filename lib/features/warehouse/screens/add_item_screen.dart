import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';

class AddItemScreen extends StatefulWidget {
  final WarehouseItem? editItem;

  const AddItemScreen({super.key, this.editItem});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _skuController = TextEditingController();
  final _currentQtyController = TextEditingController();
  final _minQtyController = TextEditingController();
  final _aisleController = TextEditingController();
  final _binController = TextEditingController();
  final _supplierController = TextEditingController();

  ItemCategory _selectedCategory = ItemCategory.produce;
  StorageSection _selectedSection = StorageSection.cold;
  String _selectedUnit = 'kg';
  DateTime? _expiryDate;
  bool _hasExpiry = true;

  final List<String> _units = [
    'kg',
    'g',
    'L',
    'mL',
    'pcs',
    'box',
    'pack',
    'bottle',
    'can',
    'bag',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.editItem != null) {
      _populateFormForEdit();
    } else {
      _generateSKU();
    }
  }

  void _populateFormForEdit() {
    final item = widget.editItem!;
    _nameController.text = item.name;
    _skuController.text = item.sku;
    _currentQtyController.text = item.currentQty.toString();
    _minQtyController.text = item.minQty.toString();
    _aisleController.text = item.aisle;
    _binController.text = item.bin;
    _supplierController.text = item.supplier;
    _selectedCategory = item.category;
    _selectedSection = item.section;
    _selectedUnit = item.unit;
    _expiryDate = item.expiryDate;
  }

  void _generateSKU() {
    // Auto-generate SKU based on category and timestamp
    final timestamp = DateTime.now().millisecondsSinceEpoch
        .toString()
        .substring(8);
    final categoryCode = _selectedCategory.name.substring(0, 2).toUpperCase();
    _skuController.text = '$categoryCode$timestamp';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEditing = widget.editItem != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Item' : 'Add New Item'),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () => _saveItem(),
            child: Text(
              isEditing ? 'Update' : 'Save',
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      colorScheme.primaryContainer,
                      colorScheme.primaryContainer.withValues(alpha: 0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isEditing ? Icons.edit : Icons.add_box,
                          color: colorScheme.primary,
                          size: 32,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isEditing
                                    ? 'Edit Item Details'
                                    : 'Add New Item',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                isEditing
                                    ? 'Update item information'
                                    : 'Fill in the details below',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Basic Information
              _buildSection('Basic Information', Icons.info, [
                // Item Name
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Item Name *',
                    hintText: 'Enter item name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.inventory),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Item name is required';
                    }
                    return null;
                  },
                  onChanged: (_) => _generateSKU(),
                ),
                const SizedBox(height: 16),

                // SKU
                TextFormField(
                  controller: _skuController,
                  decoration: InputDecoration(
                    labelText: 'SKU',
                    hintText: 'Auto-generated',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.qr_code),
                  ),
                  readOnly: true,
                ),
                const SizedBox(height: 16),

                // Category
                DropdownButtonFormField<ItemCategory>(
                  value: _selectedCategory,
                  decoration: InputDecoration(
                    labelText: 'Category *',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.category),
                  ),
                  items: ItemCategory.values
                      .where((cat) => cat != ItemCategory.all)
                      .map(
                        (category) => DropdownMenuItem(
                          value: category,
                          child: Text(category.displayName),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => _selectedCategory = value!);
                    _generateSKU();
                  },
                ),
                const SizedBox(height: 16),

                // Supplier
                TextFormField(
                  controller: _supplierController,
                  decoration: InputDecoration(
                    labelText: 'Supplier',
                    hintText: 'Enter supplier name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.business),
                  ),
                ),
              ]),
              const SizedBox(height: 24),

              // Quantity & Unit
              _buildSection('Quantity & Unit', Icons.straighten, [
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _currentQtyController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Current Quantity *',
                          hintText: '0.0',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: const Icon(Icons.inventory_2),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required';
                          }
                          if (double.tryParse(value) == null) {
                            return 'Invalid number';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedUnit,
                        decoration: InputDecoration(
                          labelText: 'Unit',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        items: _units
                            .map(
                              (unit) => DropdownMenuItem(
                                value: unit,
                                child: Text(unit),
                              ),
                            )
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _selectedUnit = value!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Min Quantity
                TextFormField(
                  controller: _minQtyController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Minimum Quantity (Reorder Threshold) *',
                    hintText: '0.0',
                    helperText: 'Alert when stock falls below this level',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.warning),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Minimum quantity is required';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Invalid number';
                    }
                    return null;
                  },
                ),
              ]),
              const SizedBox(height: 24),

              // Storage Location
              _buildSection('Storage Location', Icons.location_on, [
                // Section
                DropdownButtonFormField<StorageSection>(
                  value: _selectedSection,
                  decoration: InputDecoration(
                    labelText: 'Storage Section *',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.warehouse),
                  ),
                  items: StorageSection.values
                      .where((section) => section != StorageSection.all)
                      .map(
                        (section) => DropdownMenuItem(
                          value: section,
                          child: Text(section.displayName),
                        ),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setState(() => _selectedSection = value!),
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _aisleController,
                        decoration: InputDecoration(
                          labelText: 'Aisle',
                          hintText: 'A1, B2, etc.',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: const Icon(Icons.signpost),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _binController,
                        decoration: InputDecoration(
                          labelText: 'Bin/Shelf',
                          hintText: 'S1, S2, etc.',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: const Icon(Icons.shelves),
                        ),
                      ),
                    ),
                  ],
                ),
              ]),
              const SizedBox(height: 24),

              // Expiry Information
              _buildSection('Expiry Information', Icons.schedule, [
                SwitchListTile(
                  title: const Text('This item has an expiry date'),
                  subtitle: Text(
                    _hasExpiry
                        ? 'Expiry tracking enabled'
                        : 'No expiry date (non-perishable)',
                  ),
                  value: _hasExpiry,
                  onChanged: (value) {
                    setState(() {
                      _hasExpiry = value;
                      if (!value) _expiryDate = null;
                    });
                  },
                ),
                if (_hasExpiry) ...[
                  const SizedBox(height: 16),
                  InkWell(
                    onTap: () => _selectExpiryDate(),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Expiry Date',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.calendar_today),
                      ),
                      child: Text(
                        _expiryDate != null
                            ? '${_expiryDate!.day}/${_expiryDate!.month}/${_expiryDate!.year}'
                            : 'Select expiry date',
                        style: _expiryDate != null
                            ? theme.textTheme.bodyMedium
                            : theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                      ),
                    ),
                  ),
                ],
              ]),
              const SizedBox(height: 32),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.cancel),
                      label: const Text('Cancel'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () => _saveItem(),
                      icon: Icon(isEditing ? Icons.save : Icons.add),
                      label: Text(isEditing ? 'Update Item' : 'Add Item'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 24, color: colorScheme.primary),
              const SizedBox(width: 12),
              Text(
                title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  void _selectExpiryDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _expiryDate ?? DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );

    if (date != null) {
      setState(() => _expiryDate = date);
    }
  }

  void _saveItem() {
    if (_formKey.currentState?.validate() ?? false) {
      final action = widget.editItem != null ? 'updated' : 'added';
      Navigator.pop(context, true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Item ${_nameController.text} $action successfully (UI only)',
          ),
          action: SnackBarAction(label: 'View', onPressed: () {}),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _skuController.dispose();
    _currentQtyController.dispose();
    _minQtyController.dispose();
    _aisleController.dispose();
    _binController.dispose();
    _supplierController.dispose();
    super.dispose();
  }
}
