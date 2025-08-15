import 'package:flutter/material.dart';
import '../models/cook_models.dart';

class CookHeader extends StatelessWidget {
  final Cook cook;

  const CookHeader({super.key, required this.cook});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Avatar with status dot
          Stack(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: colorScheme.primaryContainer,
                child: cook.avatarUrl.isEmpty
                    ? Text(
                        cook.initials,
                        style: TextStyle(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      )
                    : ClipOval(
                        child: Image.network(
                          cook.avatarUrl,
                          width: 36,
                          height: 36,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Text(
                            cook.initials,
                            style: TextStyle(
                              color: colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
              ),
              // Status dot
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getStatusColor(cook.status),
                    shape: BoxShape.circle,
                    border: Border.all(color: colorScheme.surface, width: 2),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 12),

          // Name
          Expanded(
            child: Text(
              cook.name,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const SizedBox(width: 8),

          // Tasks count chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: cook.isAvailable
                  ? colorScheme.secondaryContainer
                  : Colors.orange.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${cook.tasks.length}',
              style: TextStyle(
                color: cook.isAvailable
                    ? colorScheme.onSecondaryContainer
                    : Colors.orange.shade800,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(CookStatus status) {
    switch (status) {
      case CookStatus.free:
        return Colors.green;
      case CookStatus.light:
        return Colors.yellow.shade600;
      case CookStatus.busy:
        return Colors.orange;
      case CookStatus.overloaded:
        return Colors.red;
    }
  }
}
