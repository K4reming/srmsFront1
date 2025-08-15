import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';

class PrepareShipmentTab extends StatefulWidget {
  const PrepareShipmentTab({super.key});

  @override
  State<PrepareShipmentTab> createState() => _PrepareShipmentTabState();
}

class _PrepareShipmentTabState extends State<PrepareShipmentTab> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();

  String? _selectedRecipient;
  String? _selectedPriority;
  String? _selectedShippingMethod;
  DateTime? _requestedDate;
  final List<ShipmentItem> _items = [];

  final List<String> _recipients = [
    'Kitchen - Hot Station',
    'Kitchen - Cold Station',
    'Kitchen - Pastry Station',
    'Kitchen - Grill Station',
    'Bar - Main Bar',
    'Bar - Service Bar',
    'Restaurant - Dining Room',
    'Restaurant - Private Dining',
    'Catering Department',
    'Events Department',
  ];

  final List<String> _priorities = [
    'Urgent - ASAP',
    'High - Within 1 hour',
    'Normal - Within 4 hours',
    'Low - Next business day',
  ];

  final List<String> _shippingMethods = [
    'Hand Delivery',
    'Cart Transport',
    'Refrigerated Transport',
    'Scheduled Delivery',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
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
                        Icons.local_shipping,
                        color: colorScheme.primary,
                        size: 32,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Prepare Shipment',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Create a new shipment request',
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

            // Shipment Details
            _buildSection('Shipment Details', Icons.info, [
              // Recipient
              DropdownButtonFormField<String>(
                value: _selectedRecipient,
                decoration: InputDecoration(
                  labelText: 'Recipient Department',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.location_on),
                ),
                items: _recipients
                    .map(
                      (recipient) => DropdownMenuItem(
                        value: recipient,
                        child: Text(recipient),
                      ),
                    )
                    .toList(),
                onChanged: (value) =>
                    setState(() => _selectedRecipient = value),
                validator: (value) =>
                    value == null ? 'Please select a recipient' : null,
              ),
              const SizedBox(height: 16),

              // Priority
              DropdownButtonFormField<String>(
                value: _selectedPriority,
                decoration: InputDecoration(
                  labelText: 'Priority Level',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.priority_high),
                ),
                items: _priorities
                    .map(
                      (priority) => DropdownMenuItem(
                        value: priority,
                        child: Text(priority),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _selectedPriority = value),
                validator: (value) =>
                    value == null ? 'Please select a priority' : null,
              ),
              const SizedBox(height: 16),

              // Shipping Method
              DropdownButtonFormField<String>(
                value: _selectedShippingMethod,
                decoration: InputDecoration(
                  labelText: 'Delivery Method',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.local_shipping),
                ),
                items: _shippingMethods
                    .map(
                      (method) =>
                          DropdownMenuItem(value: method, child: Text(method)),
                    )
                    .toList(),
                onChanged: (value) =>
                    setState(() => _selectedShippingMethod = value),
                validator: (value) =>
                    value == null ? 'Please select a delivery method' : null,
              ),
              const SizedBox(height: 16),

              // Requested Date
              InkWell(
                onTap: () => _selectDate(),
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Requested Delivery Date',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.calendar_today),
                  ),
                  child: Text(
                    _requestedDate != null
                        ? '${_requestedDate!.day}/${_requestedDate!.month}/${_requestedDate!.year}'
                        : 'Select date',
                    style: _requestedDate != null
                        ? theme.textTheme.bodyMedium
                        : theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                  ),
                ),
              ),
            ]),
            const SizedBox(height: 24),

            // Items Section
            _buildSection('Items to Ship (${_items.length})', Icons.inventory, [
              // Add item button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showAddItemDialog(),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Item'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Items list
              if (_items.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: colorScheme.outline.withValues(alpha: 0.2),
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: 48,
                        color: colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.6,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No items added yet',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        'Click "Add Item" to start building your shipment',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ..._items.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: _ShipmentItemCard(
                      item: item,
                      onRemove: () => _removeItem(index),
                      onEdit: () => _editItem(index),
                    ),
                  );
                }),
            ]),
            const SizedBox(height: 24),

            // Notes Section
            _buildSection('Additional Notes', Icons.note, [
              TextField(
                controller: _notesController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Enter any special instructions or notes...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: colorScheme.surfaceContainerLow,
                ),
              ),
            ]),
            const SizedBox(height: 32),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _clearForm(),
                    icon: const Icon(Icons.clear),
                    label: const Text('Clear Form'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: _items.isNotEmpty
                        ? () => _submitShipment()
                        : null,
                    icon: const Icon(Icons.send),
                    label: const Text('Submit Shipment Request'),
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

  void _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );

    if (date != null) {
      setState(() => _requestedDate = date);
    }
  }

  void _showAddItemDialog() {
    showDialog<void>(
      context: context,
      builder: (context) => _AddItemDialog(
        availableItems: DummyData.items,
        onAdd: (item) {
          setState(() => _items.add(item));
        },
      ),
    );
  }

  void _removeItem(int index) {
    setState(() => _items.removeAt(index));
  }

  void _editItem(int index) {
    showDialog<void>(
      context: context,
      builder: (context) => _AddItemDialog(
        availableItems: DummyData.items,
        initialItem: _items[index],
        onAdd: (item) {
          setState(() => _items[index] = item);
        },
      ),
    );
  }

  void _clearForm() {
    setState(() {
      _selectedRecipient = null;
      _selectedPriority = null;
      _selectedShippingMethod = null;
      _requestedDate = null;
      _items.clear();
      _notesController.clear();
    });
  }

  void _submitShipment() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Shipment request submitted for ${_items.length} items (UI only)',
          ),
          action: SnackBarAction(label: 'View', onPressed: () {}),
        ),
      );

      // Clear form after successful submission
      _clearForm();
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }
}

class ShipmentItem {
  final String itemName;
  final double quantity;
  final String unit;
  final String? notes;

  const ShipmentItem({
    required this.itemName,
    required this.quantity,
    required this.unit,
    this.notes,
  });
}

class _ShipmentItemCard extends StatelessWidget {
  final ShipmentItem item;
  final VoidCallback onRemove;
  final VoidCallback onEdit;

  const _ShipmentItemCard({
    required this.item,
    required this.onRemove,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.itemName,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '${item.quantity} ${item.unit}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                if (item.notes != null && item.notes!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    item.notes!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit, size: 20),
            tooltip: 'Edit',
          ),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.delete, size: 20),
            tooltip: 'Remove',
          ),
        ],
      ),
    );
  }
}

class _AddItemDialog extends StatefulWidget {
  final List<WarehouseItem> availableItems;
  final ShipmentItem? initialItem;
  final void Function(ShipmentItem) onAdd;

  const _AddItemDialog({
    required this.availableItems,
    required this.onAdd,
    this.initialItem,
  });

  @override
  State<_AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<_AddItemDialog> {
  WarehouseItem? _selectedItem;
  final _quantityController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialItem != null) {
      _selectedItem = widget.availableItems.firstWhere(
        (item) => item.name == widget.initialItem!.itemName,
        orElse: () => widget.availableItems.first,
      );
      _quantityController.text = widget.initialItem!.quantity.toString();
      _notesController.text = widget.initialItem!.notes ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initialItem != null ? 'Edit Item' : 'Add Item'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<WarehouseItem>(
            value: _selectedItem,
            decoration: const InputDecoration(
              labelText: 'Select Item',
              border: OutlineInputBorder(),
            ),
            items: widget.availableItems
                .map(
                  (item) =>
                      DropdownMenuItem(value: item, child: Text(item.name)),
                )
                .toList(),
            onChanged: (value) => setState(() => _selectedItem = value),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _quantityController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Quantity',
              suffixText: _selectedItem?.unit ?? '',
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _notesController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Notes (optional)',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (_selectedItem != null && _quantityController.text.isNotEmpty) {
              final quantity = double.tryParse(_quantityController.text);
              if (quantity != null && quantity > 0) {
                widget.onAdd(
                  ShipmentItem(
                    itemName: _selectedItem!.name,
                    quantity: quantity,
                    unit: _selectedItem!.unit,
                    notes: _notesController.text.isEmpty
                        ? null
                        : _notesController.text,
                  ),
                );
                Navigator.pop(context);
              }
            }
          },
          child: Text(widget.initialItem != null ? 'Update' : 'Add'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _notesController.dispose();
    super.dispose();
  }
}
