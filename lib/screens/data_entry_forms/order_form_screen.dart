import 'package:flutter/material.dart';

class OrderFormScreen extends StatefulWidget {
  final String? tableId;

  const OrderFormScreen({super.key, this.tableId});

  @override
  State<OrderFormScreen> createState() => _OrderFormScreenState();
}

class _OrderFormScreenState extends State<OrderFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _orderIdController = TextEditingController();

  String _orderStatus = 'pending';
  DateTime _orderDate = DateTime.now();
  bool _isConfirmed = false;

  // Selected items for the order
  final List<OrderItem> _orderItems = [];

  // Mock menu items
  final List<MenuItem> _menuItems = [
    MenuItem(id: 'M001', name: 'Mansaf', price: 15.50),
    MenuItem(id: 'M002', name: 'Kebab', price: 12.00),
    MenuItem(id: 'M003', name: 'Fattoush', price: 6.50),
    MenuItem(id: 'M004', name: 'Tea', price: 2.00),
    MenuItem(id: 'M005', name: 'Arabic Coffee', price: 3.00),
    MenuItem(id: 'M006', name: 'Hummus', price: 4.50),
  ];

  @override
  void initState() {
    super.initState();
    // Auto-generate order ID
    _orderIdController.text =
        'O-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
  }

  @override
  void dispose() {
    _orderIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.tableId != null
              ? 'New Order — Table ${widget.tableId}'
              : 'New Order — Data Entry Form',
        ),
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
                      Icons.restaurant,
                      size: 48,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Create New Order',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      widget.tableId != null
                          ? 'Table ${widget.tableId} order entry'
                          : 'Restaurant order management',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Order Details
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _orderIdController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'Order ID',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.confirmation_number),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Order Date',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.calendar_today),
                      ),
                      child: Text(
                        '${_orderDate.day}/${_orderDate.month}/${_orderDate.year}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Order Status
              DropdownButtonFormField<String>(
                value: _orderStatus,
                decoration: InputDecoration(
                  labelText: 'Order Status',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.assignment),
                ),
                items:
                    [
                          'pending',
                          'confirmed',
                          'preparing',
                          'ready',
                          'served',
                          'cancelled',
                        ]
                        .map(
                          (status) => DropdownMenuItem(
                            value: status,
                            child: Text(status.toUpperCase()),
                          ),
                        )
                        .toList(),
                onChanged: (value) => setState(() => _orderStatus = value!),
              ),

              const SizedBox(height: 20),

              // Order Confirmation
              CheckboxListTile(
                title: const Text('Order Confirmed'),
                subtitle: const Text('Mark as confirmed by customer'),
                value: _isConfirmed,
                onChanged: (value) =>
                    setState(() => _isConfirmed = value ?? false),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              const SizedBox(height: 32),

              // Order Items Section
              Text(
                'Order Items',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Add Items Button
              Card(
                child: ListTile(
                  leading: const Icon(Icons.add),
                  title: const Text('Add Items to Order'),
                  subtitle: Text('${_orderItems.length} items selected'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: _showAddItemsDialog,
                ),
              ),

              const SizedBox(height: 16),

              // Selected Items List
              if (_orderItems.isNotEmpty) ...[
                Card(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(
                              Icons.shopping_cart,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Selected Items',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ..._orderItems.map(
                        (item) => ListTile(
                          title: Text(item.name),
                          subtitle: Text('Quantity: ${item.quantity}'),
                          trailing: Text(
                            '\$${(item.price * item.quantity).toStringAsFixed(2)}',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                            ),
                          ),
                          onTap: () => _editOrderItem(item),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total:',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '\$${_calculateTotal().toStringAsFixed(2)}',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],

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
                      onPressed: _orderItems.isNotEmpty ? _saveOrder : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Place Order'),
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

  void _showAddItemsDialog() {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          width: 400,
          height: 500,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                'Add Items to Order',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: _menuItems.length,
                  itemBuilder: (context, index) {
                    final item = _menuItems[index];
                    return ListTile(
                      title: Text(item.name),
                      subtitle: Text('\$${item.price.toStringAsFixed(2)}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () => _addMenuItem(item),
                      ),
                    );
                  },
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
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

  void _addMenuItem(MenuItem menuItem) {
    setState(() {
      final existingIndex = _orderItems.indexWhere(
        (item) => item.name == menuItem.name,
      );
      if (existingIndex >= 0) {
        _orderItems[existingIndex] = OrderItem(
          name: menuItem.name,
          quantity: _orderItems[existingIndex].quantity + 1,
          price: menuItem.price,
        );
      } else {
        _orderItems.add(
          OrderItem(name: menuItem.name, quantity: 1, price: menuItem.price),
        );
      }
    });
    Navigator.pop(context);
  }

  void _editOrderItem(OrderItem item) {
    // Simple quantity editor
    showDialog<void>(
      context: context,
      builder: (context) {
        int quantity = item.quantity;
        return AlertDialog(
          title: Text('Edit ${item.name}'),
          content: Row(
            children: [
              IconButton(
                onPressed: quantity > 1
                    ? () {
                        quantity--;
                        (context as Element).markNeedsBuild();
                      }
                    : null,
                icon: const Icon(Icons.remove),
              ),
              Text('$quantity'),
              IconButton(
                onPressed: () {
                  quantity++;
                  (context as Element).markNeedsBuild();
                },
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  final index = _orderItems.indexWhere(
                    (i) => i.name == item.name,
                  );
                  if (index >= 0) {
                    _orderItems[index] = OrderItem(
                      name: item.name,
                      quantity: quantity,
                      price: item.price,
                    );
                  }
                });
                Navigator.pop(context);
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }

  double _calculateTotal() {
    return _orderItems.fold(
      0.0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }

  void _saveOrder() {
    if (_formKey.currentState?.validate() ?? false) {
      // UI only - show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Order ${_orderIdController.text} placed successfully (UI only)',
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }
}

class MenuItem {
  final String id;
  final String name;
  final double price;

  MenuItem({required this.id, required this.name, required this.price});
}

class OrderItem {
  final String name;
  final int quantity;
  final double price;

  OrderItem({required this.name, required this.quantity, required this.price});
}
