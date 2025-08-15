import 'package:flutter/material.dart';

class HeadChefPreviewScreen extends StatefulWidget {
  const HeadChefPreviewScreen({super.key});

  @override
  State<HeadChefPreviewScreen> createState() => _HeadChefPreviewScreenState();
}

class _HeadChefPreviewScreenState extends State<HeadChefPreviewScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Appetizers',
    'Mains',
    'Desserts',
    'Sauces',
    'Sides',
  ];

  final List<_RecipeItem> _recipes = [
    _RecipeItem(
      'Mediterranean Herb Salmon',
      'Mains',
      4,
      25,
      'Fresh Atlantic salmon with herbs and lemon',
    ),
    _RecipeItem(
      'Classic Caesar Dressing',
      'Sauces',
      8,
      10,
      'Traditional Caesar salad dressing',
    ),
    _RecipeItem(
      'Chocolate Lava Cake',
      'Desserts',
      6,
      35,
      'Rich chocolate dessert with molten center',
    ),
    _RecipeItem(
      'Garlic Herb Potatoes',
      'Sides',
      6,
      30,
      'Roasted potatoes with fresh herbs',
    ),
    _RecipeItem(
      'Mezze Hummus',
      'Appetizers',
      8,
      15,
      'Creamy Middle Eastern chickpea dip',
    ),
    _RecipeItem(
      'Beef Wellington',
      'Mains',
      2,
      90,
      'Premium beef wrapped in puff pastry',
    ),
    _RecipeItem(
      'Tiramisu',
      'Desserts',
      8,
      45,
      'Classic Italian coffee-flavored dessert',
    ),
    _RecipeItem(
      'Balsamic Glaze',
      'Sauces',
      12,
      20,
      'Reduced balsamic vinegar sauce',
    ),
  ];

  List<_RecipeItem> get _filteredRecipes {
    var recipes = _recipes;

    if (_selectedCategory != 'All') {
      recipes = recipes
          .where((recipe) => recipe.category == _selectedCategory)
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      recipes = recipes
          .where(
            (recipe) =>
                recipe.name.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                recipe.description.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    return recipes;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Head Chef — UI Preview'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Add Recipe (UI only)'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
            icon: const Icon(Icons.add),
            tooltip: 'Add Recipe',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and filters
          Container(
            padding: const EdgeInsets.all(16),
            color: colorScheme.surfaceContainerLow,
            child: Column(
              children: [
                // Search bar
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search recipes... (UI only)',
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
                  '${_filteredRecipes.length} recipes',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('View toggle (UI only)'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  icon: const Icon(Icons.view_module),
                  tooltip: 'Toggle view',
                ),
              ],
            ),
          ),

          // Recipes grid
          Expanded(
            child: _filteredRecipes.isEmpty
                ? _buildEmptyState()
                : Padding(
                    padding: const EdgeInsets.all(16),
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _getCrossAxisCount(context),
                        childAspectRatio: 0.8,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: _filteredRecipes.length,
                      itemBuilder: (context, index) {
                        final recipe = _filteredRecipes[index];
                        return _buildRecipeCard(recipe);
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
            Icons.menu_book,
            size: 64,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 16),
          Text(
            'No recipes found',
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

  Widget _buildRecipeCard(_RecipeItem recipe) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _showRecipeDetails(recipe),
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
                Icons.restaurant,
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
                      recipe.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      recipe.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(
                          Icons.people,
                          size: 16,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${recipe.servings}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          Icons.timer,
                          size: 16,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${recipe.cookTimeMinutes}m',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const Spacer(),
                        Chip(
                          label: Text(recipe.category),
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

  void _showRecipeDetails(_RecipeItem recipe) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _RecipeDetailSheet(recipe: recipe),
    );
  }
}

class _RecipeItem {
  final String name;
  final String category;
  final int servings;
  final int cookTimeMinutes;
  final String description;

  const _RecipeItem(
    this.name,
    this.category,
    this.servings,
    this.cookTimeMinutes,
    this.description,
  );
}

class _RecipeDetailSheet extends StatelessWidget {
  final _RecipeItem recipe;

  const _RecipeDetailSheet({required this.recipe});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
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
                      Icons.restaurant,
                      size: 60,
                      color: colorScheme.onSecondaryContainer.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Title and info
                  Text(
                    recipe.name,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Chip(
                        label: Text(recipe.category),
                        backgroundColor: colorScheme.secondaryContainer,
                      ),
                      const SizedBox(width: 8),
                      Chip(
                        label: Text('${recipe.servings} servings'),
                        backgroundColor: colorScheme.tertiaryContainer,
                      ),
                      const SizedBox(width: 8),
                      Chip(
                        label: Text('${recipe.cookTimeMinutes} mins'),
                        backgroundColor: colorScheme.errorContainer,
                      ),
                    ],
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
                  Text(recipe.description, style: theme.textTheme.bodyLarge),

                  const SizedBox(height: 24),

                  // Allergens
                  Text(
                    'Allergens',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: ['Gluten', 'Dairy', 'Eggs']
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

                  const SizedBox(height: 24),

                  // Ingredients (read-only)
                  Text(
                    'Ingredients',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                          [
                                '• 2 lbs fresh salmon fillet',
                                '• 3 tbsp olive oil',
                                '• 2 lemons (juiced)',
                                '• 3 cloves garlic (minced)',
                                '• Fresh herbs (dill, parsley)',
                                '• Salt and pepper to taste',
                              ]
                              .map(
                                (ingredient) => Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(
                                    ingredient,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Steps (read-only)
                  Text(
                    'Preparation Steps',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                          [
                                '1. Preheat grill to medium-high heat',
                                '2. Mix olive oil, lemon juice, and garlic',
                                '3. Season salmon with salt and pepper',
                                '4. Brush salmon with herb mixture',
                                '5. Grill for 4-6 minutes per side',
                                '6. Garnish with fresh herbs and serve',
                              ]
                              .asMap()
                              .entries
                              .map(
                                (entry) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Text(
                                    entry.value,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ),
                              )
                              .toList(),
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
}
