import 'package:flutter/material.dart';
import '../models/dining_models.dart';
import '../utils/table_utils.dart';

class DiningMergeBar extends StatelessWidget {
  final List<DiningTable> selectedTables;
  final VoidCallback onMerge;
  final VoidCallback onCancel;

  const DiningMergeBar({
    super.key,
    required this.selectedTables,
    required this.onMerge,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final canMerge = selectedTables.length == 2;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.merge,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 6),
                Text(
                  'Merge Tables',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                TextButton(
                  onPressed: onCancel,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    minimumSize: const Size(0, 28),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Cancel',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Selection info
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Column(
                children: [
                  Text(
                    'Selected: ${selectedTables.length}/2 tables',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  if (selectedTables.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      children: selectedTables.map((table) {
                        return Chip(
                          label: Text(
                            '${table.name} (${table.chairs})',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          backgroundColor: TableUtils.getStatusColor(
                            table.status,
                          ).withValues(alpha: 0.2),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                          side: BorderSide(
                            color: TableUtils.getStatusColor(table.status),
                          ),
                        );
                      }).toList(),
                    ),
                  ],

                  if (canMerge) ...[
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 14,
                          color: Theme.of(
                            context,
                          ).colorScheme.onPrimaryContainer,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          'Total chairs: ${selectedTables.fold(0, (sum, table) => sum + table.chairs)}',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onPrimaryContainer,
                              ),
                        ),
                      ],
                    ),
                  ] else ...[
                    const SizedBox(height: 6),
                    Text(
                      'Select exactly 2 tables to merge',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onPrimaryContainer.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Action button
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: canMerge ? onMerge : null,
                icon: const Icon(Icons.merge, size: 18),
                label: Text(
                  'Merge Tables',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  minimumSize: const Size(0, 36),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
