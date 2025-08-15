import 'package:flutter/material.dart';
import '../models/cook_models.dart';

class TaskDetailSheet extends StatelessWidget {
  final CookTask task;
  final List<Cook>? availableCooks;
  final void Function(Cook)? onTransfer;
  final void Function(TaskStatus)? onStatusChange;

  const TaskDetailSheet({
    super.key,
    required this.task,
    this.availableCooks,
    this.onTransfer,
    this.onStatusChange,
  });

  static void show(
    BuildContext context,
    CookTask task, {
    List<Cook>? availableCooks,
    void Function(Cook)? onTransfer,
    void Function(TaskStatus)? onStatusChange,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TaskDetailSheet(
        task: task,
        availableCooks: availableCooks,
        onTransfer: onTransfer,
        onStatusChange: onStatusChange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.8,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle bar
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Task Details',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${task.orderNumber} • ${task.tableNumber}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildStatusChip(task.status, colorScheme),
                  ],
                ),
              ),

              const Divider(),

              // Content
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  children: [
                    // Dish information
                    _buildSection(
                      'Dish',
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.dishName,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.restaurant,
                                size: 16,
                                color: colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Quantity: ${task.quantity}',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Add-ons
                    if (task.addOns != null && task.addOns!.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      _buildSection(
                        'Special Instructions',
                        Text(task.addOns!, style: theme.textTheme.bodyMedium),
                      ),
                    ],

                    const SizedBox(height: 20),

                    // Timing information
                    _buildSection(
                      'Timing',
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                size: 16,
                                color: colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Assigned ${task.timeAgo} ago',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'At ${_formatTime(task.assignedAt)}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),

              // Action buttons
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Transfer button (only show if cook is assigned and transfer callback provided)
                    if (task.assignedToCook != null &&
                        availableCooks != null &&
                        onTransfer != null) ...[
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => _showTransferDialog(context),
                          icon: const Icon(Icons.swap_horiz),
                          label: const Text('Transfer to Another Cook'),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    // Status change buttons
                    if (onStatusChange != null) ...[
                      Row(
                        children: [
                          if (task.status == TaskStatus.notStarted) ...[
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: () {
                                  onStatusChange!(TaskStatus.inProgress);
                                  Navigator.of(context).pop();
                                },
                                icon: const Icon(Icons.play_arrow),
                                label: const Text('Start Task'),
                              ),
                            ),
                          ] else if (task.status == TaskStatus.inProgress) ...[
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: () {
                                  onStatusChange!(TaskStatus.ready);
                                  Navigator.of(context).pop();
                                },
                                icon: const Icon(Icons.check_circle),
                                label: const Text('Mark Ready'),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],

                    // Close button
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Close'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showTransferDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Transfer Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select a cook to transfer "${task.dishName}" to:'),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              width: double.maxFinite,
              child: ListView.builder(
                itemCount: availableCooks!.length,
                itemBuilder: (context, index) {
                  final cook = availableCooks![index];
                  // Don't show the currently assigned cook
                  if (cook.id == task.assignedToCook) {
                    return const SizedBox.shrink();
                  }

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(cook.avatarUrl),
                      child: cook.avatarUrl.isEmpty
                          ? Text(cook.initials)
                          : null,
                    ),
                    title: Text(cook.name),
                    subtitle: Text(
                      '${cook.tasks.length} tasks • ${cook.status.name}',
                    ),
                    trailing: Icon(
                      cook.isAvailable ? Icons.check_circle : Icons.warning,
                      color: cook.isAvailable ? Colors.green : Colors.orange,
                    ),
                    onTap: () {
                      Navigator.of(context).pop(); // Close dialog
                      Navigator.of(context).pop(); // Close detail sheet
                      onTransfer!(cook);
                    },
                  );
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        const SizedBox(height: 8),
        content,
      ],
    );
  }

  Widget _buildStatusChip(TaskStatus status, ColorScheme colorScheme) {
    Color backgroundColor;
    Color textColor;
    String label;
    IconData icon;

    switch (status) {
      case TaskStatus.notStarted:
        backgroundColor = colorScheme.surfaceContainerHighest;
        textColor = colorScheme.onSurfaceVariant;
        label = 'Not Started';
        icon = Icons.schedule;
        break;
      case TaskStatus.inProgress:
        backgroundColor = Colors.amber.shade100;
        textColor = Colors.amber.shade800;
        label = 'In Progress';
        icon = Icons.restaurant;
        break;
      case TaskStatus.ready:
        backgroundColor = Colors.green.shade100;
        textColor = Colors.green.shade800;
        label = 'Ready';
        icon = Icons.check_circle;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: textColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

    return '$displayHour:$minute $period';
  }
}
