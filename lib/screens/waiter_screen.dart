import 'package:flutter/material.dart';

class WaiterScreen extends StatefulWidget {
  const WaiterScreen({super.key});

  @override
  State<WaiterScreen> createState() => _WaiterScreenState();
}

class _WaiterScreenState extends State<WaiterScreen> {
  final _orderFormKey = GlobalKey<FormState>();
  final _guestNameController = TextEditingController();
  final _guestPhoneController = TextEditingController();
  final _notesController = TextEditingController();

  String? _selectedTable;
  bool _hasActiveOrder = false;
  List<Map<String, dynamic>> _orderItems = [];

  final List<String> _mockTables = [
    'T-01',
    'T-02',
    'T-03',
    'T-04',
    'T-05',
    'T-06',
    'T-07',
    'T-08',
  ];
  final List<String> _menuSuggestions = [
    'Chicken Shawarma',
    'Beef Kebab',
    'Lamb Chops',
    'Caesar Salad',
    'Greek Salad',
    'Hummus',
    'French Fries',
    'Rice Pilaf',
    'Grilled Chicken',
    'Fish Fillet',
  ];

  // Mock recent orders
  final List<Map<String, dynamic>> _recentOrders = [
    {
      'id': 'ORD001',
      'table': 'T-01',
      'total': 45.50,
      'timestamp': DateTime.now().subtract(const Duration(minutes: 15)),
      'items': ['Chicken Shawarma x2', 'French Fries x1'],
    },
    {
      'id': 'ORD002',
      'table': 'T-03',
      'total': 28.75,
      'timestamp': DateTime.now().subtract(const Duration(hours: 1)),
      'items': ['Caesar Salad x1', 'Grilled Chicken x1'],
    },
    {
      'id': 'ORD003',
      'table': 'T-05',
      'total': 67.25,
      'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
      'items': ['Lamb Chops x2', 'Rice Pilaf x2', 'Hummus x1'],
    },
  ];

  @override
  void dispose() {
    _guestNameController.dispose();
    _guestPhoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _createOrder() {
    if (_orderFormKey.currentState!.validate() && _selectedTable != null) {
      setState(() {
        _hasActiveOrder = true;
        _orderItems = [_createEmptyOrderItem()];
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Order created for $_selectedTable (UI only)')),
      );
    }
  }

  Map<String, dynamic> _createEmptyOrderItem() {
    return {
      'name': '',
      'quantity': 1,
      'unitPrice': 0.0,
      'nameController': TextEditingController(),
      'priceController': TextEditingController(),
    };
  }

  void _addOrderItem() {
    setState(() {
      _orderItems.add(_createEmptyOrderItem());
    });
  }

  void _removeOrderItem(int index) {
    setState(() {
      _orderItems[index]['nameController'].dispose();
      _orderItems[index]['priceController'].dispose();
      _orderItems.removeAt(index);
    });
  }

  double get _subtotal {
    return _orderItems.fold(0.0, (sum, item) {
      final quantity = item['quantity'] as int;
      final unitPrice = item['unitPrice'] as double;
      return sum + (quantity * unitPrice);
    });
  }

  double get _tax {
    return _subtotal * 0.1; // 10% tax
  }

  double get _total {
    return _subtotal + _tax;
  }

  void _saveOrder() {
    if (_orderItems.isNotEmpty &&
        _orderItems.every((item) => (item['name'] as String).isNotEmpty)) {
      setState(() {
        _recentOrders.insert(0, {
          'id':
              'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
          'table': _selectedTable,
          'total': _total,
          'timestamp': DateTime.now(),
          'items': _orderItems
              .map((item) => '${item['name']} x${item['quantity']}')
              .toList(),
        });
        _hasActiveOrder = false;
        _orderItems.clear();
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Order saved (UI only)')));
    }
  }

  void _clearOrder() {
    setState(() {
      for (var item in _orderItems) {
        item['nameController'].dispose();
        item['priceController'].dispose();
      }
      _orderItems.clear();
      _hasActiveOrder = false;
    });

    _guestNameController.clear();
    _guestPhoneController.clear();
    _notesController.clear();
    _selectedTable = null;
  }

  void _showOrderDetails(Map<String, dynamic> order) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order ${order['id']}',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Table: ${order['table']}'),
            Text('Total: \$${order['total'].toStringAsFixed(2)}'),
            Text('Time: ${_formatTime(order['timestamp'] as DateTime)}'),
            const SizedBox(height: 16),
            Text(
              'Items:',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            ...(order['items'] as List<dynamic>)
                .map<Widget>((dynamic item) => Text('• $item'))
                .toList(),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);

    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else {
      return '${time.day}/${time.month} ${time.hour}:${time.minute.toString().padLeft(2, '0')}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Waiter — Orders'),
        backgroundColor: Colors.indigo.shade100,
        foregroundColor: Colors.indigo.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Start Order Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _orderFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Start Order',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo.shade800,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Table Selection
                      DropdownButtonFormField<String>(
                        value: _selectedTable,
                        decoration: const InputDecoration(
                          labelText: 'Table *',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        items: _mockTables.map((table) {
                          return DropdownMenuItem(
                            value: table,
                            child: Text(table),
                          );
                        }).toList(),
                        onChanged: (value) =>
                            setState(() => _selectedTable = value),
                        validator: (value) {
                          if (value == null) {
                            return 'Please select a table';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      // Guest Info
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _guestNameController,
                              decoration: const InputDecoration(
                                labelText: 'Guest Name (Optional)',
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _guestPhoneController,
                              decoration: const InputDecoration(
                                labelText: 'Phone (Optional)',
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                              keyboardType: TextInputType.phone,
                            ),
                          ),
                        ],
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

                      // Create Order Button
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: !_hasActiveOrder ? _createOrder : null,
                          child: Text(
                            _hasActiveOrder
                                ? 'Order Active'
                                : 'Create Order (UI only)',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Order Composer (shown when order is active)
            if (_hasActiveOrder) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Order Composer',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo.shade800,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Order Items
                      ...List.generate(_orderItems.length, (index) {
                        final item = _orderItems[index];
                        final nameController =
                            item['nameController'] as TextEditingController;
                        final priceController =
                            item['priceController'] as TextEditingController;
                        final quantity = item['quantity'] as int;
                        final name = item['name'] as String;
                        final unitPrice = item['unitPrice'] as double;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Theme.of(context).colorScheme.outline,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: TextFormField(
                                      controller: nameController,
                                      decoration: InputDecoration(
                                        labelText: 'Item Name',
                                        border: const OutlineInputBorder(),
                                        isDense: true,
                                        suffixIcon: PopupMenuButton<String>(
                                          icon: const Icon(
                                            Icons.arrow_drop_down,
                                          ),
                                          onSelected: (value) {
                                            nameController.text = value;
                                            setState(
                                              () => item['name'] = value,
                                            );
                                          },
                                          itemBuilder: (context) =>
                                              _menuSuggestions
                                                  .map(
                                                    (suggestion) =>
                                                        PopupMenuItem(
                                                          value: suggestion,
                                                          child: Text(
                                                            suggestion,
                                                          ),
                                                        ),
                                                  )
                                                  .toList(),
                                        ),
                                      ),
                                      onChanged: (value) =>
                                          setState(() => item['name'] = value),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  // Quantity Stepper
                                  Column(
                                    children: [
                                      Text(
                                        'Qty',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelSmall,
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            onPressed: quantity > 1
                                                ? () => setState(
                                                    () => item['quantity'] =
                                                        quantity - 1,
                                                  )
                                                : null,
                                            icon: const Icon(
                                              Icons.remove,
                                              size: 16,
                                            ),
                                            constraints: const BoxConstraints(
                                              minWidth: 32,
                                              minHeight: 32,
                                            ),
                                          ),
                                          Text(
                                            '$quantity',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                          IconButton(
                                            onPressed: quantity < 9
                                                ? () => setState(
                                                    () => item['quantity'] =
                                                        quantity + 1,
                                                  )
                                                : null,
                                            icon: const Icon(
                                              Icons.add,
                                              size: 16,
                                            ),
                                            constraints: const BoxConstraints(
                                              minWidth: 32,
                                              minHeight: 32,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    flex: 2,
                                    child: TextFormField(
                                      controller: priceController,
                                      decoration: const InputDecoration(
                                        labelText: 'Unit Price',
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                        prefixText: '\$',
                                      ),
                                      keyboardType: TextInputType.number,
                                      onChanged: (value) {
                                        setState(() {
                                          item['unitPrice'] =
                                              double.tryParse(value) ?? 0.0;
                                        });
                                      },
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: _orderItems.length > 1
                                        ? () => _removeOrderItem(index)
                                        : null,
                                    icon: const Icon(
                                      Icons.remove_circle,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                              if (name.isNotEmpty && unitPrice > 0)
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    'Subtotal: \$${(quantity * unitPrice).toStringAsFixed(2)}',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                            ],
                          ),
                        );
                      }),

                      // Add Item Button
                      OutlinedButton.icon(
                        onPressed: _orderItems.length < 10
                            ? _addOrderItem
                            : null,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Item Row'),
                      ),
                      const SizedBox(height: 16),

                      // Order Summary
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Subtotal:',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                Text(
                                  '\$${_subtotal.toStringAsFixed(2)}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Tax (10%):',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                Text(
                                  '\$${_tax.toStringAsFixed(2)}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total:',
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  '\$${_total.toStringAsFixed(2)}',
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _clearOrder,
                              child: const Text('Clear'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: FilledButton(
                              onPressed: _saveOrder,
                              child: const Text('Save Order (UI only)'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Recent Orders
            Text(
              'Recent Orders',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade800,
              ),
            ),
            const SizedBox(height: 12),

            ..._recentOrders.map((order) {
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(
                    'Order ${order['id']}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Table: ${order['table']}'),
                      Text('Total: \$${order['total'].toStringAsFixed(2)}'),
                      Text(
                        'Time: ${_formatTime(order['timestamp'] as DateTime)}',
                      ),
                    ],
                  ),
                  trailing: OutlinedButton(
                    onPressed: () => _showOrderDetails(order),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 32),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    child: const Text('View'),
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
