import 'package:flutter/material.dart';

class MenuPreviewScreen extends StatefulWidget {
  const MenuPreviewScreen({super.key});

  @override
  State<MenuPreviewScreen> createState() => _MenuPreviewScreenState();
}

class _MenuPreviewScreenState extends State<MenuPreviewScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Appetizers',
    'Mains',
    'Desserts',
    'Drinks',
    'Specials',
  ];

  final List<_DishItem> _dishes = [
    _DishItem(
      'Mediterranean Mezze Platter',
      'Appetizers',
      28.50,
      'Hummus, tabbouleh, olives, pita',
    ),
    _DishItem(
      'Grilled Salmon',
      'Mains',
      34.00,
      'Fresh Atlantic salmon with herbs',
    ),
    _DishItem(
      'Beef Tenderloin',
      'Mains',
      42.00,
      'Premium cut with seasonal vegetables',
    ),
    _DishItem(
      'Chocolate Lava Cake',
      'Desserts',
      12.00,
      'Warm chocolate cake with vanilla ice cream',
    ),
    _DishItem(
      'Fresh Fruit Juice',
      'Drinks',
      8.00,
      'Orange, apple, or mixed berry',
    ),
    _DishItem(
      'Chef\'s Special Pasta',
      'Specials',
      26.00,
      'Today\'s featured pasta creation',
    ),
    _DishItem(
      'Caesar Salad',
      'Appetizers',
      16.00,
      'Crisp romaine with parmesan and croutons',
    ),
    _DishItem(
      'Grilled Chicken',
      'Mains',
      24.00,
      'Herb-marinated chicken breast',
    ),
    _DishItem('Tiramisu', 'Desserts', 14.00, 'Classic Italian dessert'),
    _DishItem('Cappuccino', 'Drinks', 5.50, 'Espresso with steamed milk foam'),
  ];

  List<_DishItem> get _filteredDishes {
    var dishes = _dishes;

    if (_selectedCategory != 'All') {
      dishes = dishes
          .where((dish) => dish.category == _selectedCategory)
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      dishes = dishes
          .where(
            (dish) =>
                dish.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                dish.description.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    return dishes;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu — UI Preview'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search and filters header
          Container(
            padding: const EdgeInsets.all(16),
            color: colorScheme.surfaceContainerLow,
            child: Column(
              children: [
                // Search bar (non-functional)
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search dishes... (UI only)',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: colorScheme.surface,
                  ),
                ),
                const SizedBox(height: 12),

                // Category filters
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = _categories[index];
                      final isSelected = category == _selectedCategory;

                      return FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() => _selectedCategory = category);
                        },
                        selectedColor: colorScheme.primaryContainer,
                        checkmarkColor: colorScheme.primary,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Results header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: colorScheme.surfaceContainerLow,
            child: Row(
              children: [
                Text(
                  '${_filteredDishes.length} dishes',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    // Toggle view (UI only)
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('View toggle (UI only)'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  icon: const Icon(Icons.view_list),
                  tooltip: 'Toggle view',
                ),
              ],
            ),
          ),

          // Dishes grid
          Expanded(
            child: _filteredDishes.isEmpty
                ? _buildEmptyState()
                : Padding(
                    padding: const EdgeInsets.all(16),
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _getCrossAxisCount(context),
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: _filteredDishes.length,
                      itemBuilder: (context, index) {
                        final dish = _filteredDishes[index];
                        return _buildDishCard(dish);
                      },
                    ),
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
            Icons.restaurant_menu,
            size: 64,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 16),
          Text(
            'No dishes found',
            style: theme.textTheme.titleLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            'Try adjusting your search or filters',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDishCard(_DishItem dish) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _showDishDetails(dish),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image placeholder
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
              child: Icon(
                Icons.image,
                size: 40,
                color: colorScheme.onSecondaryContainer.withValues(alpha: 0.6),
              ),
            ),

            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dish.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dish.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '\$${dish.price.toStringAsFixed(2)}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Chip(
                          label: Text(dish.category),
                          labelStyle: TextStyle(
                            fontSize: 10,
                            color: colorScheme.onSecondaryContainer,
                          ),
                          backgroundColor: colorScheme.secondaryContainer,
                          padding: EdgeInsets.zero,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 1;
    if (width < 900) return 2;
    if (width < 1200) return 3;
    return 4;
  }

  void _showDishDetails(_DishItem dish) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _DishDetailSheet(dish: dish),
    );
  }
}

class _DishItem {
  final String name;
  final String category;
  final double price;
  final String description;

  const _DishItem(this.name, this.category, this.price, this.description);
}

class _DishDetailSheet extends StatelessWidget {
  final _DishItem dish;

  const _DishDetailSheet({required this.dish});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: colorScheme.surface,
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
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image placeholder
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.image,
                      size: 60,
                      color: colorScheme.onSecondaryContainer.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Title and price
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          dish.name,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        '\$${dish.price.toStringAsFixed(2)}',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Category
                  Chip(
                    label: Text(dish.category),
                    backgroundColor: colorScheme.secondaryContainer,
                  ),

                  const SizedBox(height: 16),

                  // Description
                  Text(
                    'Description',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(dish.description, style: theme.textTheme.bodyLarge),

                  const SizedBox(height: 24),

                  // Mock allergens
                  Text(
                    'Allergens',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: ['Gluten', 'Dairy', 'Nuts']
                        .map(
                          (allergen) => Chip(
                            label: Text(allergen),
                            backgroundColor: colorScheme.errorContainer,
                            labelStyle: TextStyle(
                              color: colorScheme.onErrorContainer,
                              fontSize: 12,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
