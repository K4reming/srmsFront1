import 'package:flutter/material.dart';

enum SummaryCardType {
  diningOccupancy,
  openOrders,
  helpRequests,
  lowStockItems,
  activeCooks,
  avgPrepTime,
  avgGuestSpend,
  tableTurnover,
  dailyBills,
  rawMaterialUsage,
}

enum TrendDirection { up, down, neutral }

class SummaryCardData {
  final String title;
  final String primaryMetric;
  final IconData? icon;
  final Color? badgeColor;
  final String? badgeText;
  final TrendDirection? trend;
  final bool hasChart;
  final bool hasAlert;
  final String? helperText;
  final VoidCallback? onTap;

  const SummaryCardData({
    required this.title,
    required this.primaryMetric,
    this.icon,
    this.badgeColor,
    this.badgeText,
    this.trend,
    this.hasChart = false,
    this.hasAlert = false,
    this.helperText,
    this.onTap,
  });
}

class DashboardSummaryData {
  static List<SummaryCardData> getDummyData(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return [
      SummaryCardData(
        title: 'Dining Occupancy',
        primaryMetric: '62%',
        icon: Icons.restaurant,
        hasChart: true,
        onTap: () => _showDetailSheet(context, 'Dining Occupancy', '62%'),
      ),
      SummaryCardData(
        title: 'Open Orders',
        primaryMetric: '18',
        icon: Icons.receipt_long,
        badgeColor: colorScheme.surfaceContainerHighest,
        badgeText: 'Today',
        hasChart: true,
        onTap: () => _showDetailSheet(context, 'Open Orders', '18'),
      ),
      SummaryCardData(
        title: 'Help Requests',
        primaryMetric: '3',
        icon: Icons.help_outline,
        hasAlert: true,
        onTap: () => _showDetailSheet(context, 'Help Requests', '3'),
      ),
      SummaryCardData(
        title: 'Low Stock Items',
        primaryMetric: '7',
        icon: Icons.inventory_2_outlined,
        badgeColor: Colors.amber,
        badgeText: 'Reorder',
        onTap: () => _showDetailSheet(context, 'Low Stock Items', '7'),
      ),
      SummaryCardData(
        title: 'Active Cooks',
        primaryMetric: '15 / 22',
        icon: Icons.group,
        helperText: '3 avatars',
        onTap: () => _showDetailSheet(context, 'Active Cooks', '15 / 22'),
      ),
      SummaryCardData(
        title: 'Avg Prep Time',
        primaryMetric: '14 min',
        icon: Icons.timer,
        hasChart: true,
        onTap: () => _showDetailSheet(context, 'Avg Prep Time', '14 min'),
      ),
      SummaryCardData(
        title: 'Avg Guest Spend',
        primaryMetric: 'JOD 18.40',
        icon: Icons.payments,
        trend: TrendDirection.up,
        onTap: () => _showDetailSheet(context, 'Avg Guest Spend', 'JOD 18.40'),
      ),
      SummaryCardData(
        title: 'Table Turnover',
        primaryMetric: '1.9x',
        icon: Icons.table_restaurant,
        hasChart: true,
        onTap: () => _showDetailSheet(context, 'Table Turnover', '1.9x'),
      ),
      SummaryCardData(
        title: 'Daily Bills',
        primaryMetric: '246',
        icon: Icons.receipt,
        hasChart: true,
        onTap: () => _showDetailSheet(context, 'Daily Bills', '246'),
      ),
      SummaryCardData(
        title: 'Raw Materials',
        primaryMetric: 'Top 3',
        icon: Icons.agriculture,
        helperText: 'Tomatoes, Chicken, Oil',
        onTap: () => _showDetailSheet(context, 'Raw Materials', 'Top 3'),
      ),
    ];
  }

  static void _showDetailSheet(
    BuildContext context,
    String title,
    String metric,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _SummaryDetailSheet(title: title, metric: metric),
    );
  }
}

class _SummaryDetailSheet extends StatelessWidget {
  final String title;
  final String metric;

  const _SummaryDetailSheet({required this.title, required this.metric});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final height = MediaQuery.of(context).size.height * 0.6;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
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
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Header
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  // Large metric display
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer.withValues(
                        alpha: 0.3,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          metric,
                          style: theme.textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Current Value',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Filter chips
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildFilterChip(context, '7d', true),
                      const SizedBox(width: 8),
                      _buildFilterChip(context, '14d', false),
                      const SizedBox(width: 8),
                      _buildFilterChip(context, '30d', false),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Placeholder chart area
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: theme.colorScheme.outline.withValues(
                            alpha: 0.2,
                          ),
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.show_chart,
                              size: 48,
                              color: theme.colorScheme.onSurfaceVariant
                                  .withValues(alpha: 0.6),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Chart visualization',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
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

  Widget _buildFilterChip(BuildContext context, String label, bool isSelected) {
    final theme = Theme.of(context);
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {},
      backgroundColor: theme.colorScheme.surface,
      selectedColor: theme.colorScheme.primaryContainer,
      labelStyle: TextStyle(
        color: isSelected
            ? theme.colorScheme.onPrimaryContainer
            : theme.colorScheme.onSurface,
      ),
    );
  }
}
