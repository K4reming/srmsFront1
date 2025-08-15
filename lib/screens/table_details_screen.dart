import 'package:flutter/material.dart';
import '../models/dining_models.dart';
import '../utils/table_utils.dart';
import '../utils/mock_data_service.dart';
import '../widgets/guest_profile_sheet.dart';

class TableDetailsScreen extends StatefulWidget {
  final DiningTable table;
  final List<DiningTable> allTables;
  final void Function(DiningTable) onTableUpdated;

  const TableDetailsScreen({
    super.key,
    required this.table,
    required this.allTables,
    required this.onTableUpdated,
  });

  @override
  State<TableDetailsScreen> createState() => _TableDetailsScreenState();
}

class _TableDetailsScreenState extends State<TableDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late DiningTable _table;
  late int _chairs;

  // Form controllers
  final _guestIdController = TextEditingController();
  final _guestNameController = TextEditingController();
  final _guestPhoneController = TextEditingController();
  final _orderNoteController = TextEditingController();
  final _tableNoteController = TextEditingController();

  final List<OrderItem> _currentOrderItems = [];
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _table = widget.table;
    _chairs = _table.chairs;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _guestIdController.dispose();
    _guestNameController.dispose();
    _guestPhoneController.dispose();
    _orderNoteController.dispose();
    _tableNoteController.dispose();
    super.dispose();
  }

  void _updateChairs(int newChairs) {
    setState(() {
      _chairs = newChairs;
      _table = _table.copyWith(chairs: newChairs);
    });
    widget.onTableUpdated(_table);
  }

  void _addGuest() {
    if (_formKey.currentState!.validate()) {
      final newGuest = Guest(
        id: _guestIdController.text.trim(),
        name: _guestNameController.text.trim(),
        phone: _guestPhoneController.text.trim().isEmpty
            ? null
            : _guestPhoneController.text.trim(),
      );

      setState(() {
        _table = _table.copyWith(
          seatedGuests: [..._table.seatedGuests, newGuest],
        );
        _table.history.add(
          TableHistoryEntry(
            id: TableUtils.generateId('H'),
            timestamp: DateTime.now(),
            type: HistoryEntryType.guestSeated,
            description: '${newGuest.name} seated',
          ),
        );
      });

      _guestIdController.clear();
      _guestNameController.clear();
      _guestPhoneController.clear();

      widget.onTableUpdated(_table);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${newGuest.name} added to table')),
      );
    }
  }

  void _unseatGuest(Guest guest) {
    setState(() {
      final updatedGuests = _table.seatedGuests
          .where((g) => g.id != guest.id)
          .toList();
      _table = _table.copyWith(seatedGuests: updatedGuests);
      _table.history.add(
        TableHistoryEntry(
          id: TableUtils.generateId('H'),
          timestamp: DateTime.now(),
          type: HistoryEntryType.guestLeft,
          description: '${guest.name} left',
        ),
      );
    });

    widget.onTableUpdated(_table);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${guest.name} removed from table')));
  }

  void _showGuestProfile(Guest guest) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => GuestProfileSheet(guest: guest),
    );
  }

  void _addTableNote() {
    if (_tableNoteController.text.trim().isNotEmpty) {
      setState(() {
        _table.history.add(
          TableHistoryEntry(
            id: TableUtils.generateId('H'),
            timestamp: DateTime.now(),
            type: HistoryEntryType.note,
            description: _tableNoteController.text.trim(),
          ),
        );
      });

      _tableNoteController.clear();
      widget.onTableUpdated(_table);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Note added')));
    }
  }

  void _addOrderItem() {
    _currentOrderItems.add(OrderItem(name: '', quantity: 1, unitPrice: 0.0));
    setState(() {});
  }

  void _removeOrderItem(int index) {
    setState(() {
      _currentOrderItems.removeAt(index);
    });
  }

  void _saveOrder(Guest selectedGuest) {
    if (_currentOrderItems.isNotEmpty &&
        _currentOrderItems.every(
          (item) =>
              item.name.isNotEmpty && item.quantity > 0 && item.unitPrice >= 0,
        )) {
      final total = _currentOrderItems.fold(
        0.0,
        (sum, item) => sum + item.subtotal,
      );
      final order = Order(
        orderId: TableUtils.generateId('O'),
        date: DateTime.now(),
        items: List.from(_currentOrderItems),
        total: total,
        note: _orderNoteController.text.trim().isEmpty
            ? null
            : _orderNoteController.text.trim(),
      );

      // Update guest's orders
      final guestIndex = _table.seatedGuests.indexWhere(
        (g) => g.id == selectedGuest.id,
      );
      if (guestIndex != -1) {
        final updatedGuest = _table.seatedGuests[guestIndex].copyWith(
          pastOrders: [..._table.seatedGuests[guestIndex].pastOrders, order],
        );

        final updatedGuests = List<Guest>.from(_table.seatedGuests);
        updatedGuests[guestIndex] = updatedGuest;

        setState(() {
          _table = _table.copyWith(seatedGuests: updatedGuests);
          _table.history.add(
            TableHistoryEntry(
              id: TableUtils.generateId('H'),
              timestamp: DateTime.now(),
              type: HistoryEntryType.order,
              description:
                  'Order ${order.orderId} for ${selectedGuest.name} - ${TableUtils.formatCurrency(total)}',
            ),
          );
        });

        _currentOrderItems.clear();
        _orderNoteController.clear();
        widget.onTableUpdated(_table);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Order saved for ${selectedGuest.name}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalChairs = TableUtils.getTotalChairs(_table, widget.allTables);

    return Scaffold(
      appBar: AppBar(
        title: Text(_table.name),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.people), text: 'Guests'),
            Tab(icon: Icon(Icons.history), text: 'History'),
            Tab(icon: Icon(Icons.edit_note), text: 'Form'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Header info
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            TableUtils.getMergedDisplayName(_table),
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: TableUtils.getStatusColor(
                                    _table.status,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  TableUtils.getStatusText(_table.status),
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                              if (_table.isMergedParent) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.secondary,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Merged',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onSecondary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Chairs control
                    Row(
                      children: [
                        Text(
                          'Chairs: ',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        IconButton(
                          onPressed: _chairs > 1
                              ? () => _updateChairs(_chairs - 1)
                              : null,
                          icon: const Icon(Icons.remove),
                        ),
                        Text(
                          '$totalChairs',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          onPressed: _chairs < 12
                              ? () => _updateChairs(_chairs + 1)
                              : null,
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildGuestsTab(),
                _buildHistoryTab(),
                _buildFormTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestsTab() {
    return Column(
      children: [
        // Add guest section
        Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    'Add Guest',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Seated: ${_table.seatedGuests.length}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Form(
                key: _formKey,
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _guestIdController,
                        decoration: const InputDecoration(
                          labelText: 'Guest ID',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        validator: TableUtils.validateGuestId,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 3,
                      child: TextFormField(
                        controller: _guestNameController,
                        decoration: const InputDecoration(
                          labelText: 'Name',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        validator: TableUtils.validateGuestName,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _guestPhoneController,
                        decoration: const InputDecoration(
                          labelText: 'Phone',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: _addGuest,
                      child: const Text('Add'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const Divider(),

        // Guests list
        Expanded(
          child: _table.seatedGuests.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.person_off,
                        size: 64,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No guests seated',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _table.seatedGuests.length,
                  itemBuilder: (context, index) {
                    final guest = _table.seatedGuests[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primaryContainer,
                          child: Text(
                            guest.name.substring(0, 1).toUpperCase(),
                            style: TextStyle(
                              color: Theme.of(
                                context,
                              ).colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(guest.name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ID: ${guest.id}'),
                            if (guest.phone != null)
                              Text('Phone: ${guest.phone}'),
                            const SizedBox(height: 4),
                            Wrap(
                              spacing: 4,
                              children: [
                                if (guest.pastOrders.isNotEmpty)
                                  Chip(
                                    label: Text(
                                      'Past orders: ${guest.pastOrders.length}',
                                    ),
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                if (guest.pastNotes.isNotEmpty)
                                  Chip(
                                    label: Text(
                                      'Notes: ${guest.pastNotes.length}',
                                    ),
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                              ],
                            ),
                          ],
                        ),
                        trailing: PopupMenuButton<String>(
                          itemBuilder: (context) => [
                            PopupMenuItem<String>(
                              value: 'profile',
                              onTap: () => _showGuestProfile(guest),
                              child: const Row(
                                children: [
                                  Icon(Icons.person),
                                  SizedBox(width: 8),
                                  Text('Profile'),
                                ],
                              ),
                            ),
                            PopupMenuItem<String>(
                              value: 'unseat',
                              onTap: () => _unseatGuest(guest),
                              child: const Row(
                                children: [
                                  Icon(Icons.remove_circle),
                                  SizedBox(width: 8),
                                  Text('Unseat'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildHistoryTab() {
    final sortedHistory = _table.history.toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return Column(
      children: [
        // Add note section
        Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add Table Note',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _tableNoteController,
                      decoration: const InputDecoration(
                        hintText: 'Enter note...',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      maxLines: 2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: _addTableNote,
                    child: const Text('Add'),
                  ),
                ],
              ),
            ],
          ),
        ),

        const Divider(),

        // History list
        Expanded(
          child: sortedHistory.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.history,
                        size: 64,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No history yet',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: sortedHistory.length,
                  itemBuilder: (context, index) {
                    final entry = sortedHistory[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: _getHistoryColor(entry.type),
                          child: Icon(
                            _getHistoryIcon(entry.type),
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        title: Text(entry.description),
                        subtitle: Text(
                          TableUtils.formatDateTime(entry.timestamp),
                        ),
                        trailing: Text(
                          _getHistoryTypeText(entry.type),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: _getHistoryColor(entry.type),
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildFormTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quick Order Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Order',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Guest selection
                  if (_table.seatedGuests.isNotEmpty) ...[
                    DropdownButtonFormField<Guest>(
                      decoration: const InputDecoration(
                        labelText: 'Select Guest',
                        border: OutlineInputBorder(),
                      ),
                      items: _table.seatedGuests.map((guest) {
                        return DropdownMenuItem(
                          value: guest,
                          child: Text('${guest.name} (${guest.id})'),
                        );
                      }).toList(),
                      onChanged: (guest) {
                        // Store selected guest for order
                      },
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Order items
                  ...List.generate(_currentOrderItems.length, (index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: DropdownButtonFormField<String>(
                              decoration: const InputDecoration(
                                labelText: 'Item',
                                isDense: true,
                              ),
                              items: MockDataService.getMockMenuItems().map((
                                item,
                              ) {
                                return DropdownMenuItem(
                                  value: item,
                                  child: Text(item),
                                );
                              }).toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  _currentOrderItems[index] = OrderItem(
                                    name: value,
                                    quantity:
                                        _currentOrderItems[index].quantity,
                                    unitPrice:
                                        _currentOrderItems[index].unitPrice,
                                  );
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Qty',
                                isDense: true,
                              ),
                              keyboardType: TextInputType.number,
                              initialValue: _currentOrderItems[index].quantity
                                  .toString(),
                              onChanged: (value) {
                                final qty = int.tryParse(value) ?? 1;
                                _currentOrderItems[index] = OrderItem(
                                  name: _currentOrderItems[index].name,
                                  quantity: qty,
                                  unitPrice:
                                      _currentOrderItems[index].unitPrice,
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Price',
                                isDense: true,
                              ),
                              keyboardType: TextInputType.number,
                              initialValue: _currentOrderItems[index].unitPrice
                                  .toString(),
                              onChanged: (value) {
                                final price = double.tryParse(value) ?? 0.0;
                                _currentOrderItems[index] = OrderItem(
                                  name: _currentOrderItems[index].name,
                                  quantity: _currentOrderItems[index].quantity,
                                  unitPrice: price,
                                );
                              },
                            ),
                          ),
                          IconButton(
                            onPressed: () => _removeOrderItem(index),
                            icon: const Icon(Icons.remove_circle),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 8),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: _addOrderItem,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Item'),
                      ),
                      const Spacer(),
                      if (_currentOrderItems.isNotEmpty)
                        Text(
                          'Total: ${TableUtils.formatCurrency(_currentOrderItems.fold(0.0, (sum, item) => sum + item.subtotal))}',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Order note
                  TextFormField(
                    controller: _orderNoteController,
                    decoration: const InputDecoration(
                      labelText: 'Order Note (Optional)',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),

                  const SizedBox(height: 16),

                  // Save order button
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed:
                          _table.seatedGuests.isNotEmpty &&
                              _currentOrderItems.isNotEmpty
                          ? () {
                              // For demo, use first guest
                              if (_table.seatedGuests.isNotEmpty) {
                                _saveOrder(_table.seatedGuests.first);
                              }
                            }
                          : null,
                      child: const Text('Save Order'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getHistoryColor(HistoryEntryType type) {
    switch (type) {
      case HistoryEntryType.order:
        return Colors.green;
      case HistoryEntryType.note:
        return Colors.blue;
      case HistoryEntryType.statusChange:
        return Colors.orange;
      case HistoryEntryType.guestSeated:
        return Colors.purple;
      case HistoryEntryType.guestLeft:
        return Colors.red;
    }
  }

  IconData _getHistoryIcon(HistoryEntryType type) {
    switch (type) {
      case HistoryEntryType.order:
        return Icons.restaurant;
      case HistoryEntryType.note:
        return Icons.note;
      case HistoryEntryType.statusChange:
        return Icons.update;
      case HistoryEntryType.guestSeated:
        return Icons.person_add;
      case HistoryEntryType.guestLeft:
        return Icons.person_remove;
    }
  }

  String _getHistoryTypeText(HistoryEntryType type) {
    switch (type) {
      case HistoryEntryType.order:
        return 'Order';
      case HistoryEntryType.note:
        return 'Note';
      case HistoryEntryType.statusChange:
        return 'Status';
      case HistoryEntryType.guestSeated:
        return 'Guest In';
      case HistoryEntryType.guestLeft:
        return 'Guest Out';
    }
  }
}
