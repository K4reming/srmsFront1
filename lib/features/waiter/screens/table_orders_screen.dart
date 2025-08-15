import 'package:flutter/material.dart';
import '../models/waiter_models.dart';
import '../models/dummy_data.dart';
import '../widgets/order_item_tile.dart';
import 'menu_picker_screen.dart';
import 'pending_items_sheet.dart';
import 'reservation_form_sheet.dart';

class TableOrdersScreen extends StatefulWidget {
  final int tableId;

  const TableOrdersScreen({super.key, required this.tableId});

  @override
  State<TableOrdersScreen> createState() => _TableOrdersScreenState();
}

class _TableOrdersScreenState extends State<TableOrdersScreen> {
  late RestaurantTable _table;
  List<OrderItem> _orderItems = [];
  double _subtotal = 0;
  double _serviceCharge = 0;
  double _total = 0;

  @override
  void initState() {
    super.initState();
    _loadTableData();
  }

  void _loadTableData() {
    // Find table
    _table = WaiterDummyData.tables.firstWhere(
      (table) => table.id == widget.tableId,
      orElse: () =>
          RestaurantTable(id: widget.tableId, status: 'Vacant', chairs: 4),
    );

    // Load existing order if any
    final existingOrder = WaiterDummyData.activeOrders
        .where((order) => order.tableId == widget.tableId)
        .firstOrNull;

    if (existingOrder != null) {
      setState(() {
        _orderItems = List.from(existingOrder.items);
        _calculateTotals();
      });
    }
  }

  void _calculateTotals() {
    setState(() {
      _subtotal = _orderItems.fold(0, (sum, item) => sum + item.lineTotal);
      _serviceCharge = _subtotal * 0.1; // 10% service
      _total = _subtotal + _serviceCharge;
    });
  }

  void _updateItemQuantity(int itemId, int newQuantity) {
    setState(() {
      if (newQuantity <= 0) {
        _orderItems.removeWhere((item) => item.id == itemId);
      } else {
        final index = _orderItems.indexWhere((item) => item.id == itemId);
        if (index != -1) {
          _orderItems[index] = _orderItems[index].copyWith(
            quantity: newQuantity,
          );
        }
      }
      _calculateTotals();
    });
  }

  void _addMenuItem(MenuItem menuItem, List<String> selectedAddOns) {
    setState(() {
      final newItem = OrderItem(
        id: DateTime.now().millisecondsSinceEpoch, // Simple ID generation
        name: menuItem.name,
        price: menuItem.price,
        quantity: 1,
        addOns: selectedAddOns,
        category: menuItem.category,
      );
      _orderItems.add(newItem);
      _calculateTotals();
    });
  }

  void _showMenuPicker() {
    Navigator.push(
      context,
      MaterialPageRoute<MenuItem>(
        builder: (context) => const MenuPickerScreen(),
      ),
    ).then((result) {
      if (result != null) {
        _addMenuItem(result, []); // Simplified - no add-ons selection for now
      }
    });
  }

  void _showPendingItems() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => PendingItemsSheet(tableId: widget.tableId),
    );
  }

  void _showReservationForm() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => ReservationFormSheet(tableId: widget.tableId),
    );
  }

  void _cancelOrder() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Order'),
        content: const Text('Are you sure you want to cancel this order?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Order cancelled (UI-only)')),
              );
              setState(() {
                _orderItems.clear();
                _calculateTotals();
              });
            },
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }

  void _splitTable() {
    if (_table.isMerged) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Table split (UI-only)')));
    }
  }

  Color _getStatusColor() {
    switch (_table.status) {
      case 'Vacant':
        return Colors.green;
      case 'Occupied':
        return Colors.orange;
      case 'Cleaning':
        return Colors.blue;
      case 'Closed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final pendingItemsCount = WaiterDummyData.pendingItems
        .where((item) => item.tableId == widget.tableId)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Table ${widget.tableId}'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          if (_table.isMerged)
            IconButton(
              onPressed: _splitTable,
              icon: const Icon(Icons.call_split),
              tooltip: 'Split Table',
            ),
          IconButton(
            onPressed: _showReservationForm,
            icon: const Icon(Icons.event_note),
            tooltip: 'Make Reservation',
          ),
        ],
      ),
      body: Column(
        children: [
          // Table status header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: statusColor.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.table_restaurant, color: statusColor),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Table ${widget.tableId}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${_table.status} • ${_table.chairs} chairs',
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    _table.status,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Order items list
          Expanded(
            child: _orderItems.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.restaurant_menu,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No items in order',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Tap "Add Dish" to start ordering',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _orderItems.length,
                    itemBuilder: (context, index) {
                      final item = _orderItems[index];
                      return OrderItemTile(
                        item: item,
                        onQuantityChanged: (newQuantity) =>
                            _updateItemQuantity(item.id, newQuantity),
                      );
                    },
                  ),
          ),

          // Bottom summary bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              children: [
                // Totals
                if (_orderItems.isNotEmpty) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Subtotal:'),
                      Text('\$${_subtotal.toStringAsFixed(2)}'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Service (10%):'),
                      Text('\$${_serviceCharge.toStringAsFixed(2)}'),
                    ],
                  ),
                  const Divider(height: 16),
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
                  const SizedBox(height: 16),
                ],

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _showMenuPicker,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Dish'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (pendingItemsCount > 0)
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _showPendingItems,
                          icon: Stack(
                            children: [
                              const Icon(Icons.pending_actions),
                              if (pendingItemsCount > 0)
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    constraints: const BoxConstraints(
                                      minWidth: 16,
                                      minHeight: 16,
                                    ),
                                    child: Text(
                                      '$pendingItemsCount',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          label: const Text('Pending'),
                        ),
                      ),
                    if (_orderItems.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: _cancelOrder,
                        icon: const Icon(Icons.cancel),
                        label: const Text('Cancel'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.withValues(alpha: 0.1),
                          foregroundColor: Colors.red,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
