import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';

class ItemsFilterBar extends StatelessWidget {
  final String searchQuery;
  final ItemCategory selectedCategory;
  final StorageSection selectedSection;
  final String sortBy;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<ItemCategory> onCategoryChanged;
  final ValueChanged<StorageSection> onSectionChanged;
  final ValueChanged<String> onSortChanged;

  const ItemsFilterBar({
    super.key,
    required this.searchQuery,
    required this.selectedCategory,
    required this.selectedSection,
    required this.sortBy,
    required this.onSearchChanged,
    required this.onCategoryChanged,
    required this.onSectionChanged,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final screenWidth = MediaQuery.of(context).size.width;
    final isCompact = screenWidth < 600;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        border: Border(
          bottom: BorderSide(color: colorScheme.outline.withValues(alpha: 0.1)),
        ),
      ),
      child: Column(
        children: [
          // Search field
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Search items or SKU...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: colorScheme.surfaceContainerHigh,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Sort menu
              PopupMenuButton<String>(
                initialValue: sortBy,
                onSelected: onSortChanged,
                icon: Icon(Icons.sort, color: colorScheme.onSurfaceVariant),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'Name',
                    child: Text('Sort by Name'),
                  ),
                  const PopupMenuItem(
                    value: 'Quantity',
                    child: Text('Sort by Quantity'),
                  ),
                  const PopupMenuItem(
                    value: 'Expiry',
                    child: Text('Sort by Expiry'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Filter chips
          if (isCompact) ...[
            // Compact layout for mobile
            _buildCompactFilters(context),
          ] else ...[
            // Full layout for tablets
            _buildFullFilters(context),
          ],
        ],
      ),
    );
  }

  Widget _buildCompactFilters(BuildContext context) {
    return Column(
      children: [
        // Category filters
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildCategoryChip(context, ItemCategory.all, 'All'),
              const SizedBox(width: 8),
              _buildCategoryChip(context, ItemCategory.produce, 'Produce'),
              const SizedBox(width: 8),
              _buildCategoryChip(context, ItemCategory.meat, 'Meat'),
              const SizedBox(width: 8),
              _buildCategoryChip(context, ItemCategory.dairy, 'Dairy'),
              const SizedBox(width: 8),
              _buildCategoryChip(context, ItemCategory.dry, 'Dry'),
              const SizedBox(width: 8),
              _buildCategoryChip(context, ItemCategory.beverages, 'Beverages'),
              const SizedBox(width: 8),
              _buildCategoryChip(
                context,
                ItemCategory.condiments,
                'Condiments',
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Section filters
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildSectionChip(context, StorageSection.all, 'All'),
              const SizedBox(width: 8),
              _buildSectionChip(context, StorageSection.a, 'Section A'),
              const SizedBox(width: 8),
              _buildSectionChip(context, StorageSection.b, 'Section B'),
              const SizedBox(width: 8),
              _buildSectionChip(context, StorageSection.c, 'Section C'),
              const SizedBox(width: 8),
              _buildSectionChip(context, StorageSection.cold, 'Cold'),
              const SizedBox(width: 8),
              _buildSectionChip(context, StorageSection.freezer, 'Freezer'),
              const SizedBox(width: 8),
              _buildSectionChip(context, StorageSection.dry, 'Dry'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFullFilters(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category filters
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            _buildCategoryChip(context, ItemCategory.all, 'All'),
            _buildCategoryChip(context, ItemCategory.produce, 'Produce'),
            _buildCategoryChip(context, ItemCategory.meat, 'Meat'),
            _buildCategoryChip(context, ItemCategory.dairy, 'Dairy'),
            _buildCategoryChip(context, ItemCategory.dry, 'Dry'),
            _buildCategoryChip(context, ItemCategory.beverages, 'Beverages'),
            _buildCategoryChip(context, ItemCategory.condiments, 'Condiments'),
          ],
        ),
        const SizedBox(height: 8),
        // Section filters
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            _buildSectionChip(context, StorageSection.all, 'All Sections'),
            _buildSectionChip(context, StorageSection.a, 'Section A'),
            _buildSectionChip(context, StorageSection.b, 'Section B'),
            _buildSectionChip(context, StorageSection.c, 'Section C'),
            _buildSectionChip(context, StorageSection.cold, 'Cold Storage'),
            _buildSectionChip(context, StorageSection.freezer, 'Freezer'),
            _buildSectionChip(context, StorageSection.dry, 'Dry Storage'),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryChip(
    BuildContext context,
    ItemCategory category,
    String label,
  ) {
    final theme = Theme.of(context);
    final isSelected = selectedCategory == category;

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onCategoryChanged(category),
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      selectedColor: theme.colorScheme.primaryContainer,
      labelStyle: TextStyle(
        color: isSelected
            ? theme.colorScheme.onPrimaryContainer
            : theme.colorScheme.onSurface,
        fontSize: 12,
      ),
    );
  }

  Widget _buildSectionChip(
    BuildContext context,
    StorageSection section,
    String label,
  ) {
    final theme = Theme.of(context);
    final isSelected = selectedSection == section;

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onSectionChanged(section),
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      selectedColor: theme.colorScheme.secondaryContainer,
      labelStyle: TextStyle(
        color: isSelected
            ? theme.colorScheme.onSecondaryContainer
            : theme.colorScheme.onSurface,
        fontSize: 12,
      ),
    );
  }
}
