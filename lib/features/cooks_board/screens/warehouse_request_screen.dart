import 'package:flutter/material.dart';
import '../../../features/warehouse/models/warehouse_models.dart';

class WarehouseRequestScreen extends StatefulWidget {
  const WarehouseRequestScreen({super.key});

  @override
  State<WarehouseRequestScreen> createState() => _WarehouseRequestScreenState();
}

class _WarehouseRequestScreenState extends State<WarehouseRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();

  List<RequestItemData> _requestItems = [];
  final List<WarehouseItem> _availableItems = DummyData.items;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _addRequestItem() {
    setState(() {
      _requestItems.add(
        RequestItemData(
          item: _availableItems.first,
          quantity: 1.0,
          notes: null,
        ),
      );
    });
  }

  void _removeRequestItem(int index) {
    setState(() {
      _requestItems.removeAt(index);
    });
  }

  void _updateRequestItem(int index, RequestItemData updatedItem) {
    setState(() {
      _requestItems[index] = updatedItem;
    });
  }

  void _submitRequest() {
    if (_formKey.currentState!.validate() && _requestItems.isNotEmpty) {
      // Create kitchen request
      final _ = KitchenRequest(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        requestedBy: 'Kitchen Staff', // In real app, get from auth
        requestDate: DateTime.now(),
        status: RequestStatus.pending,
        notes: _notesController.text.trim().isEmpty
            ? ''
            : _notesController.text.trim(),
        items: _requestItems
            .map(
              (item) => RequestItem(
                itemName: item.item.name,
                quantity: item.quantity,
                unit: item.item.unit,
                notes: item.notes,
              ),
            )
            .toList(),
      );

      // Show success message and navigate back
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Warehouse request submitted successfully'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.of(context).pop();
    } else if (_requestItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add at least one item to your request'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Items from Warehouse'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        actions: [
          TextButton.icon(
            onPressed: _requestItems.isEmpty ? null : _submitRequest,
            icon: const Icon(Icons.send),
            label: const Text('Submit'),
            style: TextButton.styleFrom(
              foregroundColor: colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            // Request items section
            Expanded(
              child: _requestItems.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _requestItems.length,
                      itemBuilder: (context, index) {
                        return _buildRequestItemCard(index);
                      },
                    ),
            ),

            // Notes section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLowest,
                border: Border(
                  top: BorderSide(
                    color: colorScheme.outline.withValues(alpha: 0.2),
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Additional Notes (Optional)',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Add any special requests or urgency notes...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _addRequestItem,
                          icon: const Icon(Icons.add),
                          label: const Text('Add Item'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _requestItems.isEmpty
                              ? null
                              : _submitRequest,
                          icon: const Icon(Icons.send),
                          label: const Text('Submit Request'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 80,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No items requested yet',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add items you need from the warehouse',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _addRequestItem,
            icon: const Icon(Icons.add),
            label: const Text('Add First Item'),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestItemCard(int index) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final item = _requestItems[index];

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with item selection and remove button
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Item ${index + 1}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => _removeRequestItem(index),
                  icon: const Icon(Icons.delete_outline),
                  color: colorScheme.error,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Item dropdown
            DropdownButtonFormField<WarehouseItem>(
              value: item.item,
              decoration: const InputDecoration(
                labelText: 'Select Item',
                border: OutlineInputBorder(),
              ),
              items: _availableItems.map((warehouseItem) {
                return DropdownMenuItem(
                  value: warehouseItem,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(warehouseItem.name),
                      Text(
                        '${warehouseItem.category.displayName} • Available: ${warehouseItem.currentQty} ${warehouseItem.unit}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (selectedItem) {
                if (selectedItem != null) {
                  _updateRequestItem(index, item.copyWith(item: selectedItem));
                }
              },
              validator: (value) =>
                  value == null ? 'Please select an item' : null,
            ),

            const SizedBox(height: 12),

            // Quantity input
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    initialValue: item.quantity.toString(),
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Quantity',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter quantity';
                      }
                      final quantity = double.tryParse(value);
                      if (quantity == null || quantity <= 0) {
                        return 'Enter valid quantity';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      final quantity = double.tryParse(value);
                      if (quantity != null && quantity > 0) {
                        _updateRequestItem(
                          index,
                          item.copyWith(quantity: quantity),
                        );
                      }
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: colorScheme.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      item.item.unit,
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Item notes
            TextFormField(
              initialValue: item.notes,
              decoration: const InputDecoration(
                labelText: 'Notes (Optional)',
                hintText: 'Any specific requirements...',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
              onChanged: (value) {
                _updateRequestItem(
                  index,
                  item.copyWith(notes: value.isEmpty ? null : value),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Helper class for managing request item data
class RequestItemData {
  final WarehouseItem item;
  final double quantity;
  final String? notes;

  RequestItemData({required this.item, required this.quantity, this.notes});

  RequestItemData copyWith({
    WarehouseItem? item,
    double? quantity,
    String? notes,
  }) {
    return RequestItemData(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
    );
  }
}
