import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';
import 'quick_add_item_widget.dart';

class ResponsiveWarehouseLayout extends StatefulWidget {
  final Widget child;

  const ResponsiveWarehouseLayout({super.key, required this.child});

  @override
  State<ResponsiveWarehouseLayout> createState() =>
      _ResponsiveWarehouseLayoutState();
}

class _ResponsiveWarehouseLayoutState extends State<ResponsiveWarehouseLayout> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 840; // MD breakpoint

    if (!isTablet) {
      // On phone, show just the main content
      return widget.child;
    }

    // On tablet, show side-by-side layout with alerts panel
    return Row(
      children: [
        // Main content (70% width)
        Expanded(flex: 7, child: widget.child),

        // Alerts side panel (30% width)
        Container(
          width: screenWidth * 0.3,
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.outline.withValues(alpha: 0.2),
              ),
            ),
          ),
          child: Column(
            children: [
              const QuickAddItemWidget(),
              const Expanded(child: _AlertsPanel()),
            ],
          ),
        ),
      ],
    );
  }
}

class _AlertsPanel extends StatefulWidget {
  const _AlertsPanel();

  @override
  State<_AlertsPanel> createState() => _AlertsPanelState();
}

class _AlertsPanelState extends State<_AlertsPanel> {
  String _selectedFilter = 'All';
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
        case 'All':
          return true;
        case 'Low Stock':
          return item.stockLevel == StockLevel.low;
        case 'Critical':
          return item.stockLevel == StockLevel.critical;
        case 'Expiring Soon':
          return item.isExpiringSoon && !item.isExpired;
        case 'Expired':
          return item.isExpired;
        default:
          return true;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      color: colorScheme.surfaceContainerLow,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              border: Border(
                bottom: BorderSide(
                  color: colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.notifications_active,
                  color: colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Alerts',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _alertItems.isEmpty
                        ? colorScheme.surfaceContainerLow
                        : colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${_alertItems.length}',
                    style: TextStyle(
                      color: _alertItems.isEmpty
                          ? colorScheme.onSurfaceVariant
                          : colorScheme.onErrorContainer,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Filter dropdown
          Container(
            padding: const EdgeInsets.all(12),
            child: DropdownButtonFormField<String>(
              value: _selectedFilter,
              decoration: InputDecoration(
                labelText: 'Filter Alerts',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                isDense: true,
              ),
              items:
                  ['All', 'Low Stock', 'Critical', 'Expiring Soon', 'Expired']
                      .map(
                        (filter) => DropdownMenuItem(
                          value: filter,
                          child: Text(
                            filter,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      )
                      .toList(),
              onChanged: (value) => setState(() => _selectedFilter = value!),
            ),
          ),

          // Alerts list
          Expanded(
            child: _filteredAlertItems.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _filteredAlertItems.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final item = _filteredAlertItems[index];
                      return _buildAlertItem(item);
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle,
              size: 48,
              color: colorScheme.primary.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 12),
            Text(
              'No alerts',
              style: theme.textTheme.titleMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              'All items are within normal levels',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertItem(WarehouseItem item) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final primaryAlert = _getPrimaryAlert(item);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: primaryAlert.color.withValues(alpha: 0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Item header
            Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: primaryAlert.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Icon(
                    item.categoryIcon,
                    color: primaryAlert.color,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.name,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Stock info
            Text(
              '${item.currentQty.toStringAsFixed(1)} / ${item.minQty.toStringAsFixed(1)} ${item.unit}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),

            // Expiry info (if applicable)
            if (item.isExpiringSoon || item.isExpired)
              Text(
                item.isExpired
                    ? 'Expired ${(-item.daysUntilExpiry)}d ago'
                    : 'Expires in ${item.daysUntilExpiry}d',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: item.isExpired
                      ? colorScheme.error
                      : colorScheme.tertiary,
                  fontWeight: FontWeight.w500,
                ),
              ),

            const SizedBox(height: 8),

            // Alert chip and action
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: primaryAlert.color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    primaryAlert.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 24,
                  child: ElevatedButton(
                    onPressed: () => _orderItem(item),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryAlert.color,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: const Size(0, 24),
                    ),
                    child: const Text('Order', style: TextStyle(fontSize: 10)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  _AlertInfo _getPrimaryAlert(WarehouseItem item) {
    if (item.stockLevel == StockLevel.critical) {
      return _AlertInfo('CRITICAL', Colors.red);
    } else if (item.isExpired) {
      return _AlertInfo('EXPIRED', Colors.red);
    } else if (item.stockLevel == StockLevel.low) {
      return _AlertInfo('LOW', Colors.amber.shade700);
    } else if (item.isExpiringSoon) {
      return _AlertInfo('EXPIRING', Colors.deepPurple);
    }
    return _AlertInfo('OK', Colors.green);
  }

  void _orderItem(WarehouseItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order placed for ${item.name} (UI only)'),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}

class _AlertInfo {
  final String label;
  final Color color;

  const _AlertInfo(this.label, this.color);
}
