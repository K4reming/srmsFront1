import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';

class ItemCard extends StatelessWidget {
  final WarehouseItem item;
  final bool isListView;
  final VoidCallback? onTap;

  const ItemCard({
    super.key,
    required this.item,
    this.isListView = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (isListView) {
      return _buildListTile(context, theme, colorScheme);
    } else {
      return _buildGridCard(context, theme, colorScheme);
    }
  }

  Widget _buildListTile(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      elevation: 1,
      margin: EdgeInsets.zero,
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(item.categoryIcon, color: colorScheme.primary, size: 24),
        ),
        title: Text(
          item.name,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${item.sku} • ${item.aisle} • ${item.bin}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  '${item.currentQty.toStringAsFixed(1)} ${item.unit}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 8),
                if (item.stockLevel != StockLevel.ok) _buildStockBadge(context),
                if (item.isExpiringSoon) _buildExpiryBadge(context),
              ],
            ),
          ],
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  Widget _buildGridCard(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with icon and badges
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(
                        alpha: 0.3,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      item.categoryIcon,
                      color: colorScheme.primary,
                      size: 20,
                    ),
                  ),
                  const Spacer(),
                  Column(
                    children: [
                      if (item.stockLevel != StockLevel.ok)
                        _buildStockBadge(context),
                      if (item.isExpiringSoon) ...[
                        if (item.stockLevel != StockLevel.ok)
                          const SizedBox(height: 4),
                        _buildExpiryBadge(context),
                      ],
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Item name
              Text(
                item.name,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),

              // SKU and location
              Text(
                '${item.sku} • ${item.aisle}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),

              Text(
                item.bin,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const Spacer(),

              // Quantity
              Text(
                '${item.currentQty.toStringAsFixed(1)} ${item.unit}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStockBadge(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    String text;
    Color color;

    switch (item.stockLevel) {
      case StockLevel.critical:
        text = 'CRITICAL';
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
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildExpiryBadge(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final days = item.daysUntilExpiry;
    String text;
    Color color;

    if (days <= 0) {
      text = 'EXPIRED';
      color = colorScheme.error;
    } else if (days == 1) {
      text = 'EXPIRES TODAY';
      color = colorScheme.error;
    } else {
      text = 'EXP ${days}D';
      color = colorScheme.tertiary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
