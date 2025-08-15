import 'package:flutter/material.dart';
import '../models/menu_models.dart';

class EmployeeMenuCard extends StatelessWidget {
  final MenuItem menuItem;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onToggleAvailability;
  final bool showActions;

  const EmployeeMenuCard({
    super.key,
    required this.menuItem,
    this.onTap,
    this.onEdit,
    this.onToggleAvailability,
    this.showActions = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with image placeholder and status
            Container(
              height: 120,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                color: colorScheme.surfaceContainer,
              ),
              child: Stack(
                children: [
                  // Image placeholder
                  Center(
                    child: Icon(
                      Icons.restaurant_menu,
                      size: 48,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),

                  // Status badges
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Row(
                      children: [
                        if (!menuItem.isAvailable)
                          _buildBadge('OUT OF STOCK', Colors.red, Colors.white),
                        if (menuItem.isFeatured)
                          _buildBadge(
                            'FEATURED',
                            colorScheme.tertiary,
                            colorScheme.onTertiary,
                          ),
                      ],
                    ),
                  ),

                  // Price
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        '\$${menuItem.price.toStringAsFixed(2)}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title and rating
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            menuItem.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (menuItem.rating > 0) ...[
                          const SizedBox(width: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, size: 16, color: Colors.amber),
                              const SizedBox(width: 2),
                              Text(
                                menuItem.rating.toStringAsFixed(1),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Description
                    Expanded(
                      child: Text(
                        menuItem.description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Dietary indicators
                    Wrap(
                      spacing: 4,
                      children: [
                        if (menuItem.isVegetarian)
                          _buildDietaryIcon(
                            Icons.eco,
                            Colors.green,
                            'Vegetarian',
                          ),
                        if (menuItem.isVegan)
                          _buildDietaryIcon(
                            Icons.grass,
                            Colors.lightGreen,
                            'Vegan',
                          ),
                        if (menuItem.isGlutenFree)
                          _buildDietaryIcon(
                            Icons.no_food,
                            Colors.orange,
                            'Gluten Free',
                          ),
                        if (menuItem.spiceLevel > 0)
                          _buildSpiceIndicator(menuItem.spiceLevel),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Preparation time and category
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${menuItem.preparationTime} min',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _getCategoryDisplayName(menuItem.category),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSecondaryContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Action buttons for employees
                    if (showActions) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: onEdit,
                              icon: const Icon(Icons.edit, size: 16),
                              label: const Text('Edit'),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: onToggleAvailability,
                              icon: Icon(
                                menuItem.isAvailable
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                size: 16,
                              ),
                              label: Text(
                                menuItem.isAvailable ? 'Disable' : 'Enable',
                              ),
                              style: FilledButton.styleFrom(
                                backgroundColor: menuItem.isAvailable
                                    ? Colors.orange
                                    : Colors.green,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String text, Color backgroundColor, Color textColor) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildDietaryIcon(IconData icon, Color color, String tooltip) {
    return Tooltip(
      message: tooltip,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }

  Widget _buildSpiceIndicator(int level) {
    return Tooltip(
      message: 'Spice Level: $level/5',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          5,
          (index) => Icon(
            Icons.local_fire_department,
            size: 12,
            color: index < level ? Colors.red : Colors.grey.shade300,
          ),
        ),
      ),
    );
  }

  String _getCategoryDisplayName(String category) {
    switch (category.toLowerCase()) {
      case 'appetizers':
        return 'Appetizer';
      case 'mains':
        return 'Main Course';
      case 'desserts':
        return 'Dessert';
      case 'beverages':
        return 'Beverage';
      case 'specials':
        return 'Special';
      default:
        return category;
    }
  }
}
