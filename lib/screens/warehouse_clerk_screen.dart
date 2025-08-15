import 'package:flutter/material.dart';

class WarehouseClerkScreen extends StatefulWidget {
  const WarehouseClerkScreen({super.key});

  @override
  State<WarehouseClerkScreen> createState() => _WarehouseClerkScreenState();
}

class _WarehouseClerkScreenState extends State<WarehouseClerkScreen> {
  final _formKey = GlobalKey<FormState>();
  final _itemNameController = TextEditingController();
  final _skuController = TextEditingController();
  final _quantityController = TextEditingController();
  final _minQuantityController = TextEditingController();
  final _notesController = TextEditingController();
  final _searchController = TextEditingController();

  String _selectedUnit = 'pcs';
  DateTime? _expiryDate;
  int _quantity = 0;
  String _searchQuery = '';

  final List<String> _units = [
    'pcs',
    'kg',
    'lbs',
    'boxes',
    'cartons',
    'bottles',
  ];
  final List<String> _adjustReasons = [
    'Stock In',
    'Stock Out',
    'Damaged',
    'Expired',
    'Transfer',
  ];

  // Mock inventory data
  List<Map<String, dynamic>> _inventoryItems = [
    {
      'name': 'Chicken Breast',
      'sku': 'CHK001',
      'quantity': 50,
      'minQuantity': 10,
      'unit': 'kg',
      'expiry': DateTime(2025, 8, 20),
    },
    {
      'name': 'Rice Bags',
      'sku': 'RIC001',
      'quantity': 25,
      'minQuantity': 5,
      'unit': 'bags',
      'expiry': DateTime(2025, 12, 15),
    },
    {
      'name': 'Cooking Oil',
      'sku': 'OIL001',
      'quantity': 8,
      'minQuantity': 12,
      'unit': 'bottles',
      'expiry': DateTime(2025, 9, 30),
    },
    {
      'name': 'Paper Plates',
      'sku': 'PLT001',
      'quantity': 200,
      'minQuantity': 50,
      'unit': 'pcs',
      'expiry': null,
    },
  ];

  @override
  void dispose() {
    _itemNameController.dispose();
    _skuController.dispose();
    _quantityController.dispose();
    _minQuantityController.dispose();
    _notesController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredItems {
    return _inventoryItems.where((item) {
      final name = (item['name'] as String).toLowerCase();
      final sku = (item['sku'] as String).toLowerCase();
      return name.contains(_searchQuery.toLowerCase()) ||
          sku.contains(_searchQuery.toLowerCase());
    }).toList();
  }

  void _clearForm() {
    _itemNameController.clear();
    _skuController.clear();
    _quantityController.clear();
    _minQuantityController.clear();
    _notesController.clear();
    setState(() {
      _selectedUnit = 'pcs';
      _expiryDate = null;
      _quantity = 0;
    });
  }

  void _saveItem() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _inventoryItems.add({
          'name': _itemNameController.text,
          'sku': _skuController.text,
          'quantity': _quantity,
          'minQuantity': int.tryParse(_minQuantityController.text) ?? 0,
          'unit': _selectedUnit,
          'expiry': _expiryDate,
        });
      });

      _clearForm();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Item added to inventory (UI only)')),
      );
    }
  }

  void _adjustQuantity(int index, int adjustment, String reason) {
    setState(() {
      _inventoryItems[index]['quantity'] =
          (_inventoryItems[index]['quantity'] + adjustment).clamp(0, 9999);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Quantity adjusted: $reason (UI only)')),
    );
  }

  void _showAdjustDialog(int index) {
    int adjustment = 0;
    String selectedReason = _adjustReasons.first;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Adjust Quantity',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              Text(
                'Item: ${_inventoryItems[index]['name']}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                'Current: ${_inventoryItems[index]['quantity']} ${_inventoryItems[index]['unit']}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Adjustment:',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  IconButton(
                    onPressed: () => setModalState(() => adjustment--),
                    icon: const Icon(Icons.remove),
                  ),
                  Text(
                    '$adjustment',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => setModalState(() => adjustment++),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: selectedReason,
                decoration: const InputDecoration(
                  labelText: 'Reason',
                  border: OutlineInputBorder(),
                ),
                items: _adjustReasons.map((reason) {
                  return DropdownMenuItem(value: reason, child: Text(reason));
                }).toList(),
                onChanged: (value) =>
                    setModalState(() => selectedReason = value!),
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        _adjustQuantity(index, adjustment, selectedReason);
                        Navigator.pop(context);
                      },
                      child: const Text('Apply'),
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

  @override
  Widget build(BuildContext context) {
    final filteredItems = _filteredItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Warehouse — Clerk'),
        backgroundColor: Colors.amber.shade100,
        foregroundColor: Colors.amber.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick Add Item Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick Add Item',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.amber.shade800,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Item Name
                      TextFormField(
                        controller: _itemNameController,
                        decoration: const InputDecoration(
                          labelText: 'Item Name *',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter item name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      // SKU and Unit
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: TextFormField(
                              controller: _skuController,
                              decoration: const InputDecoration(
                                labelText: 'SKU *',
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter SKU';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: _selectedUnit,
                              decoration: const InputDecoration(
                                labelText: 'Unit',
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                              items: _units.map((unit) {
                                return DropdownMenuItem(
                                  value: unit,
                                  child: Text(unit),
                                );
                              }).toList(),
                              onChanged: (value) =>
                                  setState(() => _selectedUnit = value!),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Quantity Stepper
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Quantity:',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                          IconButton(
                            onPressed: _quantity > 0
                                ? () => setState(() => _quantity--)
                                : null,
                            icon: const Icon(Icons.remove),
                          ),
                          Text(
                            '$_quantity',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            onPressed: _quantity < 999
                                ? () => setState(() => _quantity++)
                                : null,
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Min Quantity
                      TextFormField(
                        controller: _minQuantityController,
                        decoration: const InputDecoration(
                          labelText: 'Min Quantity',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 12),

                      // Expiry Date
                      InkWell(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now().add(
                              const Duration(days: 30),
                            ),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 365 * 2),
                            ),
                          );
                          if (date != null) {
                            setState(() => _expiryDate = date);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Theme.of(context).colorScheme.outline,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.calendar_today, size: 20),
                              const SizedBox(width: 8),
                              Text(
                                _expiryDate != null
                                    ? 'Expiry: ${_expiryDate!.day}/${_expiryDate!.month}/${_expiryDate!.year}'
                                    : 'Select Expiry Date (Optional)',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Notes
                      TextFormField(
                        controller: _notesController,
                        decoration: const InputDecoration(
                          labelText: 'Notes',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        maxLines: 2,
                      ),
                      const SizedBox(height: 16),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _clearForm,
                              child: const Text('Clear'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: FilledButton(
                              onPressed: _saveItem,
                              child: const Text('Save (UI only)'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Inventory List
            Text(
              'Inventory List',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.amber.shade800,
              ),
            ),
            const SizedBox(height: 12),

            // Search
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search items...',
                prefixIcon: const Icon(Icons.search, size: 20),
                border: const OutlineInputBorder(),
                isDense: true,
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
            const SizedBox(height: 16),

            // Items List
            ...filteredItems.map((item) {
              final index = _inventoryItems.indexOf(item);
              final quantity = item['quantity'] as int;
              final minQuantity = item['minQuantity'] as int;
              final expiry = item['expiry'] as DateTime?;
              final isLowStock = quantity < minQuantity;
              final isExpiringSoon =
                  expiry != null &&
                  expiry.difference(DateTime.now()).inDays <= 7;

              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                color: isLowStock
                    ? Colors.red.shade50
                    : isExpiringSoon
                    ? Colors.orange.shade50
                    : null,
                child: ListTile(
                  title: Text(
                    item['name'] as String,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('SKU: ${item['sku']}'),
                      Text('$quantity/$minQuantity ${item['unit']}'),
                      if (expiry != null)
                        Text(
                          'Expires: ${expiry.day}/${expiry.month}/${expiry.year}',
                          style: TextStyle(
                            color: isExpiringSoon
                                ? Colors.orange.shade800
                                : null,
                          ),
                        ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isLowStock)
                        Icon(
                          Icons.warning,
                          color: Colors.red.shade600,
                          size: 20,
                        ),
                      if (isExpiringSoon)
                        Icon(
                          Icons.schedule,
                          color: Colors.orange.shade600,
                          size: 20,
                        ),
                      const SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: () => _showAdjustDialog(index),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 32),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                        child: const Text('Adjust'),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
