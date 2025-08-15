import 'package:flutter/material.dart';
import '../../features/warehouse/screens/alerts_screen.dart';

enum OperationalCardType {
  occupiedTables,
  ordersInProgress,
  helpRequests,
  importantNotifications,
}

class OperationalCardData {
  final String title;
  final String primaryMetric;
  final IconData icon;
  final bool hasProgressBar;
  final double? progressValue;
  final bool hasAlert;
  final bool hasBadge;
  final VoidCallback? onTap;

  const OperationalCardData({
    required this.title,
    required this.primaryMetric,
    required this.icon,
    this.hasProgressBar = false,
    this.progressValue,
    this.hasAlert = false,
    this.hasBadge = false,
    this.onTap,
  });
}

class OperationalSummaryData {
  static List<OperationalCardData> getDummyData(BuildContext context) {
    return [
      OperationalCardData(
        title: 'Occupied Tables',
        primaryMetric: '24 / 40',
        icon: Icons.table_restaurant,
        hasProgressBar: true,
        progressValue: 0.6, // 24/40 = 60%
        onTap: () => _showTablesDetail(context),
      ),
      OperationalCardData(
        title: 'Orders In Progress',
        primaryMetric: '18',
        icon: Icons.receipt_long,
        onTap: () => _navigateToActiveOrders(context),
      ),
      OperationalCardData(
        title: 'Help Requests',
        primaryMetric: '3',
        icon: Icons.help_outline,
        hasAlert: true,
        onTap: () => _navigateToHelpRequests(context),
      ),
      OperationalCardData(
        title: 'Important Notifications',
        primaryMetric: '5',
        icon: Icons.notifications,
        hasBadge: true,
        onTap: () => _showNotificationsCenter(context),
      ),
    ];
  }

  static void _showTablesDetail(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _TablesDetailSheet(),
    );
  }

  static void _navigateToActiveOrders(BuildContext context) {
    // Navigate to existing Waiter Active Orders if available
    try {
      Navigator.pushNamed(context, '/waiter/active-orders');
    } catch (e) {
      _showSimpleDetail(
        context,
        'Active Orders',
        'No active orders module available',
      );
    }
  }

  static void _navigateToHelpRequests(BuildContext context) {
    // Navigate to existing Waiter Help Requests if available
    try {
      Navigator.pushNamed(context, '/waiter/help-requests');
    } catch (e) {
      _showSimpleDetail(
        context,
        'Help Requests',
        'No help requests module available',
      );
    }
  }

  static void _showNotificationsCenter(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _NotificationsCenterSheet(),
    );
  }

  static void _showSimpleDetail(
    BuildContext context,
    String title,
    String message,
  ) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _TablesDetailSheet extends StatelessWidget {
  const _TablesDetailSheet();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final height = MediaQuery.of(context).size.height * 0.5;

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
                    'Tables Status',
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
                  _buildStatusCard(context, 'Vacant', '16', Colors.green),
                  const SizedBox(height: 12),
                  _buildStatusCard(context, 'Occupied', '24', Colors.blue),
                  const SizedBox(height: 12),
                  _buildStatusCard(context, 'Cleaning', '0', Colors.orange),
                  const SizedBox(height: 12),
                  _buildStatusCard(context, 'Closed', '0', Colors.grey),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(
    BuildContext context,
    String status,
    String count,
    Color color,
  ) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              status,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            count,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationsCenterSheet extends StatelessWidget {
  const _NotificationsCenterSheet();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final height = MediaQuery.of(context).size.height * 0.7;

    final notifications = [
      {'title': 'Low stock: Tomatoes', 'type': 'warning', 'time': '2 min ago'},
      {'title': 'Printer offline', 'type': 'error', 'time': '5 min ago'},
      {'title': 'Unpaid bill >30m', 'type': 'warning', 'time': '15 min ago'},
      {
        'title': 'New reservation: Table 12',
        'type': 'info',
        'time': '20 min ago',
      },
      {'title': 'Staff break reminder', 'type': 'info', 'time': '25 min ago'},
    ];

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
                Icon(Icons.notifications, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Notifications Center',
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
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: notifications.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return _buildNotificationTile(context, notification);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile(
    BuildContext context,
    Map<String, String> notification,
  ) {
    final theme = Theme.of(context);
    final type = notification['type']!;

    IconData icon;
    Color color;

    switch (type) {
      case 'error':
        icon = Icons.error_outline;
        color = theme.colorScheme.error;
        break;
      case 'warning':
        icon = Icons.warning_amber_outlined;
        color = Colors.amber.shade700;
        break;
      default:
        icon = Icons.info_outline;
        color = theme.colorScheme.primary;
    }

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        notification['title']!,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        notification['time']!,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: theme.colorScheme.onSurfaceVariant,
      ),
      onTap: () {
        final title = notification['title']!;
        if (title.contains('Low stock')) {
          // Navigate to Warehouse Management alerts
          Navigator.pop(context); // Close notification sheet first
          _navigateToWarehouseAlerts(context);
        } else {
          // Placeholder action for other notifications
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('View: $title'),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      },
    );
  }

  void _navigateToWarehouseAlerts(BuildContext context) {
    // Navigate to warehouse alerts screen
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => const AlertsScreen()),
    );
  }
}
