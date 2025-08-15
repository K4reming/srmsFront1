import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';

class ItemDetailSheet extends StatefulWidget {
  final WarehouseItem item;

  const ItemDetailSheet({super.key, required this.item});

  @override
  State<ItemDetailSheet> createState() => _ItemDetailSheetState();
}

class _ItemDetailSheetState extends State<ItemDetailSheet> {
  late double _minQty;

  @override
  void initState() {
    super.initState();
    _minQty = widget.item.minQty;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final height = MediaQuery.of(context).size.height * 0.75;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    widget.item.categoryIcon,
                    color: colorScheme.primary,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.item.name,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        widget.item.sku,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stock info block
                  _buildInfoBlock(context, 'Stock Information', Icons.inventory, [
                    _buildInfoRow(
                      'Current Quantity',
                      '${widget.item.currentQty.toStringAsFixed(1)} ${widget.item.unit}',
                    ),
                    _buildInfoRow(
                      'Minimum Quantity',
                      '${_minQty.toStringAsFixed(1)} ${widget.item.unit}',
                    ),
                    if (widget.item.stockLevel != StockLevel.ok)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: _buildStockStatusChip(),
                      ),
                  ]),
                  const SizedBox(height: 24),

                  // Storage info block
                  _buildInfoBlock(
                    context,
                    'Storage Location',
                    Icons.location_on,
                    [
                      _buildInfoRow(
                        'Section',
                        widget.item.section.name.toUpperCase(),
                      ),
                      _buildInfoRow('Aisle', widget.item.aisle),
                      _buildInfoRow('Bin', widget.item.bin),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Additional details block
                  _buildInfoBlock(context, 'Details', Icons.info, [
                    _buildInfoRow('Category', widget.item.categoryName),
                    _buildInfoRow('Unit', widget.item.unit),
                    _buildInfoRow('Supplier', widget.item.supplier),
                    _buildInfoRow(
                      'Expiry Date',
                      _formatDate(widget.item.expiryDate),
                      trailing: widget.item.isExpiringSoon
                          ? _buildExpiryChip()
                          : null,
                    ),
                  ]),
                  const SizedBox(height: 32),

                  // Actions
                  _buildActions(context),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBlock(
    BuildContext context,
    String title,
    IconData icon,
    List<Widget> children,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {Widget? trailing}) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (trailing != null) ...[const SizedBox(width: 8), trailing],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStockStatusChip() {
    final colorScheme = Theme.of(context).colorScheme;
    String text;
    Color color;

    switch (widget.item.stockLevel) {
      case StockLevel.critical:
        text = 'CRITICAL STOCK';
        color = colorScheme.error;
        break;
      case StockLevel.low:
        text = 'LOW STOCK';
        color = Colors.amber.shade700;
        break;
      case StockLevel.ok:
        return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildExpiryChip() {
    final colorScheme = Theme.of(context).colorScheme;
    final days = widget.item.daysUntilExpiry;
    String text;
    Color color;

    if (days <= 0) {
      text = 'EXPIRED';
      color = colorScheme.error;
    } else if (days == 1) {
      text = 'EXPIRES TODAY';
      color = colorScheme.error;
    } else {
      text = 'Expires in $days days';
      color = colorScheme.tertiary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => _showAdjustMinQtyDialog(context),
            icon: const Icon(Icons.edit),
            label: const Text('Adjust Min Quantity'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _markAsOrdered(context),
            icon: const Icon(Icons.shopping_cart),
            label: const Text('Mark as Ordered'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  void _showAdjustMinQtyDialog(BuildContext context) {
    final controller = TextEditingController(text: _minQty.toString());

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Adjust Minimum Quantity'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Current minimum: ${widget.item.minQty} ${widget.item.unit}'),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'New minimum quantity',
                suffixText: widget.item.unit,
                border: const OutlineInputBorder(),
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
              final newValue = double.tryParse(controller.text);
              if (newValue != null && newValue > 0) {
                setState(() => _minQty = newValue);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Minimum quantity updated to ${newValue.toStringAsFixed(1)} ${widget.item.unit} (UI only)',
                    ),
                  ),
                );
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _markAsOrdered(BuildContext context) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.item.name} marked as ordered (UI only)'),
        action: SnackBarAction(label: 'Undo', onPressed: () {}),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now).inDays;

    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Tomorrow';
    } else if (difference > 0) {
      return '${date.day}/${date.month}/${date.year}';
    } else {
      return 'Expired ${(-difference)} days ago';
    }
  }
}
