import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';
import '../sheets/item_detail_sheet.dart';

enum AlertType { all, lowStock, critical, expiringSoon, expired }

extension AlertTypeExtension on AlertType {
  String get displayName {
    switch (this) {
      case AlertType.all:
        return 'All Alerts';
      case AlertType.lowStock:
        return 'Low Stock';
      case AlertType.critical:
        return 'Critical';
      case AlertType.expiringSoon:
        return 'Expiring Soon';
      case AlertType.expired:
        return 'Expired';
    }
  }

  Color getColor(ColorScheme colorScheme) {
    switch (this) {
      case AlertType.all:
        return colorScheme.primary;
      case AlertType.lowStock:
        return Colors.amber;
      case AlertType.critical:
        return colorScheme.error;
      case AlertType.expiringSoon:
        return colorScheme.tertiary;
      case AlertType.expired:
        return colorScheme.error;
    }
  }
}

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  AlertType _selectedFilter = AlertType.all;
  final Set<String> _reviewedItems = <String>{};

  List<WarehouseItem> get _alertItems {
    final allItems = DummyData.items;
    return allItems.where((item) {
      if (_reviewedItems.contains(item.id)) return false;

      final hasLowStock = item.stockLevel != StockLevel.ok;
      final isExpiringSoon = item.isExpiringSoon;
      final isExpired = item.isExpired;

      return hasLowStock || isExpiringSoon || isExpired;
    }).toList();
  }

  List<WarehouseItem> get _filteredAlertItems {
    return _alertItems.where((item) {
      switch (_selectedFilter) {
        case AlertType.all:
          return true;
        case AlertType.lowStock:
          return item.stockLevel == StockLevel.low;
        case AlertType.critical:
          return item.stockLevel == StockLevel.critical;
        case AlertType.expiringSoon:
          return item.isExpiringSoon && !item.isExpired;
        case AlertType.expired:
          return item.isExpired;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Warehouse Alerts'),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _alertItems.isEmpty
                      ? colorScheme.surfaceContainerLow
                      : colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_alertItems.length} alerts',
                  style: TextStyle(
                    color: _alertItems.isEmpty
                        ? colorScheme.onSurfaceVariant
                        : colorScheme.onErrorContainer,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            padding: const EdgeInsets.all(16),
            color: colorScheme.surface,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: AlertType.values.map((type) {
                  final isSelected = _selectedFilter == type;
                  final count = _getFilterCount(type);

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(type.displayName),
                          if (count > 0) ...[
                            const SizedBox(width: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? colorScheme.onPrimary
                                    : type.getColor(colorScheme),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                count.toString(),
                                style: TextStyle(
                                  color: isSelected
                                      ? colorScheme.primary
                                      : Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      selected: isSelected,
                      selectedColor: type
                          .getColor(colorScheme)
                          .withValues(alpha: 0.2),
                      onSelected: (selected) {
                        setState(() => _selectedFilter = type);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Results header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: colorScheme.surfaceContainerLow,
            child: Row(
              children: [
                Text(
                  '${_filteredAlertItems.length} alert${_filteredAlertItems.length != 1 ? 's' : ''}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                if (_filteredAlertItems.isNotEmpty)
                  TextButton.icon(
                    onPressed: () => _markAllAsReviewed(),
                    icon: const Icon(Icons.check_circle_outline, size: 16),
                    label: const Text('Mark All Reviewed'),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Alerts list
          Expanded(
            child: _filteredAlertItems.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredAlertItems.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = _filteredAlertItems[index];
                      return _AlertItemRow(
                        item: item,
                        onTap: () => _showItemDetail(item),
                        onOrder: () => _orderItem(item),
                        onAdjustMin: () => _adjustMinQuantity(item),
                        onMarkReviewed: () => _markAsReviewed(item.id),
                      );
                    },
                  ),
          ),
        ],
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
            Icons.check_circle,
            size: 64,
            color: colorScheme.primary.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 16),
          Text(
            _selectedFilter == AlertType.all
                ? 'No alerts right now'
                : 'No ${_selectedFilter.displayName.toLowerCase()} alerts',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _selectedFilter == AlertType.all
                ? 'All items are within normal levels'
                : 'Try selecting a different filter',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  int _getFilterCount(AlertType type) {
    return _alertItems.where((item) {
      switch (type) {
        case AlertType.all:
          return true;
        case AlertType.lowStock:
          return item.stockLevel == StockLevel.low;
        case AlertType.critical:
          return item.stockLevel == StockLevel.critical;
        case AlertType.expiringSoon:
          return item.isExpiringSoon && !item.isExpired;
        case AlertType.expired:
          return item.isExpired;
      }
    }).length;
  }

  void _showItemDetail(WarehouseItem item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ItemDetailSheet(item: item),
    );
  }

  void _orderItem(WarehouseItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order placed for ${item.name} (UI only)'),
        action: SnackBarAction(label: 'Undo', onPressed: () {}),
      ),
    );
  }

  void _adjustMinQuantity(WarehouseItem item) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Adjust Minimum Quantity'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Current minimum: ${item.minQty} ${item.unit}'),
            const SizedBox(height: 16),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'New minimum quantity',
                suffixText: item.unit,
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
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Minimum quantity updated for ${item.name} (UI only)',
                  ),
                ),
              );
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _markAsReviewed(String itemId) {
    setState(() => _reviewedItems.add(itemId));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Item marked as reviewed (UI only)'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _markAllAsReviewed() {
    setState(() {
      _reviewedItems.addAll(_filteredAlertItems.map((item) => item.id));
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${_filteredAlertItems.length} items marked as reviewed (UI only)',
        ),
      ),
    );
  }
}

class _AlertItemRow extends StatelessWidget {
  final WarehouseItem item;
  final VoidCallback onTap;
  final VoidCallback onOrder;
  final VoidCallback onAdjustMin;
  final VoidCallback onMarkReviewed;

  const _AlertItemRow({
    required this.item,
    required this.onTap,
    required this.onOrder,
    required this.onAdjustMin,
    required this.onMarkReviewed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final alerts = _getItemAlerts();
    final primaryAlert = alerts.first;

    return Card(
      elevation: 0,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: primaryAlert.color.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Category icon and severity indicator
              Stack(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(
                        alpha: 0.3,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      item.categoryIcon,
                      color: colorScheme.primary,
                      size: 28,
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: primaryAlert.color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: colorScheme.surface,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),

              // Item info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      item.category.displayName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Stock info
                    Text(
                      'Stock: ${item.currentQty.toStringAsFixed(1)} / ${item.minQty.toStringAsFixed(1)} ${item.unit}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),

                    // Expiry info (if applicable)
                    if (item.isExpiringSoon || item.isExpired)
                      Text(
                        item.isExpired
                            ? 'Expired ${(-item.daysUntilExpiry)} days ago'
                            : 'Expires in ${item.daysUntilExpiry} days',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: item.isExpired
                              ? colorScheme.error
                              : colorScheme.tertiary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                    // Alert chips
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: alerts
                          .map(
                            (alert) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: alert.color,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                alert.label,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),

              // Quick actions
              Column(
                children: [
                  SizedBox(
                    width: 80,
                    child: ElevatedButton(
                      onPressed: onOrder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryAlert.color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        minimumSize: const Size(0, 32),
                      ),
                      child: const Text(
                        'Order',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      switch (value) {
                        case 'adjust':
                          onAdjustMin();
                          break;
                        case 'reviewed':
                          onMarkReviewed();
                          break;
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'adjust',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 16),
                            SizedBox(width: 8),
                            Text('Adjust Min'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'reviewed',
                        child: Row(
                          children: [
                            Icon(Icons.check, size: 16),
                            SizedBox(width: 8),
                            Text('Mark Reviewed'),
                          ],
                        ),
                      ),
                    ],
                    child: Container(
                      width: 80,
                      height: 32,
                      decoration: BoxDecoration(
                        border: Border.all(color: colorScheme.outline),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.more_horiz, size: 16),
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

  List<_AlertInfo> _getItemAlerts() {
    final alerts = <_AlertInfo>[];

    if (item.stockLevel == StockLevel.critical) {
      alerts.add(_AlertInfo('CRITICAL', Colors.red));
    } else if (item.stockLevel == StockLevel.low) {
      alerts.add(_AlertInfo('LOW', Colors.amber.shade700));
    }

    if (item.isExpired) {
      alerts.add(_AlertInfo('EXPIRED', Colors.red));
    } else if (item.isExpiringSoon) {
      alerts.add(_AlertInfo('EXPIRING', Colors.deepPurple));
    }

    return alerts.isNotEmpty ? alerts : [_AlertInfo('OK', Colors.green)];
  }
}

class _AlertInfo {
  final String label;
  final Color color;

  const _AlertInfo(this.label, this.color);
}
