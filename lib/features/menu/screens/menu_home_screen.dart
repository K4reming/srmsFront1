import 'package:flutter/material.dart';
import '../models/menu_models.dart';
import '../data/menu_dummy_data.dart';
import '../widgets/employee_menu_card.dart';
import '../widgets/menu_quick_actions.dart';
import '../../shared/widgets/item_form_screen.dart';

class EmployeeMenuHomeScreen extends StatefulWidget {
  const EmployeeMenuHomeScreen({super.key});

  @override
  State<EmployeeMenuHomeScreen> createState() => _EmployeeMenuHomeScreenState();
}

class _EmployeeMenuHomeScreenState extends State<EmployeeMenuHomeScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  List<MenuItem> _filteredItems = [];
  List<MenuCategory> _categories = [];
  MenuFilters _currentFilters = const MenuFilters();

  @override
  void initState() {
    super.initState();
    _categories = MenuDummyData.getCategories();
    _tabController = TabController(length: _categories.length + 1, vsync: this);
    _loadMenuItems();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _loadMenuItems() {
    setState(() {
      if (_tabController.index == 0) {
        // All items
        _filteredItems = MenuDummyData.getAllMenuItems();
      } else {
        // Category specific items
        final categoryId = _categories[_tabController.index - 1].id;
        _filteredItems = MenuDummyData.getItemsByCategory(categoryId);
      }
      _applyFilters();
    });
  }

  void _onSearchChanged() {
    setState(() {
      if (_searchController.text.isEmpty) {
        _loadMenuItems();
      } else {
        _filteredItems = MenuDummyData.searchItems(_searchController.text);
        _applyFilters();
      }
    });
  }

  void _applyFilters() {
    setState(() {
      _filteredItems = _filteredItems.where((item) {
        // Show available only filter
        if (_currentFilters.showAvailableOnly && !item.isAvailable) {
          return false;
        }

        // Show featured only filter
        if (_currentFilters.showFeaturedOnly && !item.isFeatured) {
          return false;
        }

        // Price range filter
        if (item.price < _currentFilters.minPrice ||
            item.price > _currentFilters.maxPrice) {
          return false;
        }

        // Dietary filters
        for (final dietary in _currentFilters.dietaryFilters) {
          switch (dietary) {
            case 'vegetarian':
              if (!item.isVegetarian) return false;
              break;
            case 'vegan':
              if (!item.isVegan) return false;
              break;
            case 'gluten-free':
              if (!item.isGlutenFree) return false;
              break;
          }
        }

        // Spice level filter
        if (item.spiceLevel > _currentFilters.maxSpiceLevel) {
          return false;
        }

        return true;
      }).toList();
    });
  }

  void _onEditItem(MenuItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Edit ${item.name} (Feature coming soon)'),
        action: SnackBarAction(label: 'OK', onPressed: () {}),
      ),
    );
  }

  void _onToggleAvailability(MenuItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          item.isAvailable
              ? '${item.name} marked as unavailable'
              : '${item.name} marked as available',
        ),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            // Undo functionality would be implemented here
          },
        ),
      ),
    );
  }

  void _showFiltersDialog() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Menu Filters'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: const Text('Available items only'),
                value: _currentFilters.showAvailableOnly,
                onChanged: (value) {
                  setState(() {
                    _currentFilters = _currentFilters.copyWith(
                      showAvailableOnly: value,
                    );
                  });
                },
              ),
              SwitchListTile(
                title: const Text('Featured items only'),
                value: _currentFilters.showFeaturedOnly,
                onChanged: (value) {
                  setState(() {
                    _currentFilters = _currentFilters.copyWith(
                      showFeaturedOnly: value,
                    );
                  });
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Price Range: \$${_currentFilters.minPrice.toStringAsFixed(0)} - \$${_currentFilters.maxPrice.toStringAsFixed(0)}',
              ),
              RangeSlider(
                values: RangeValues(
                  _currentFilters.minPrice,
                  _currentFilters.maxPrice,
                ),
                min: 0,
                max: 50,
                divisions: 50,
                onChanged: (values) {
                  setState(() {
                    _currentFilters = _currentFilters.copyWith(
                      minPrice: values.start,
                      maxPrice: values.end,
                    );
                  });
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _currentFilters = const MenuFilters();
              });
              Navigator.of(context).pop();
              _applyFilters();
            },
            child: const Text('Reset'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              _applyFilters();
            },
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive grid columns
    int crossAxisCount;
    if (screenWidth >= 1200) {
      crossAxisCount = 4; // LG
    } else if (screenWidth >= 840) {
      crossAxisCount = 3; // MD
    } else if (screenWidth >= 600) {
      crossAxisCount = 2; // SM
    } else {
      crossAxisCount = 1; // XS
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Management'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _showFiltersDialog,
            icon: const Icon(Icons.filter_list),
            tooltip: 'Filters',
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Add new menu item (Feature coming soon)'),
                ),
              );
            },
            icon: const Icon(Icons.add),
            tooltip: 'Add Menu Item',
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(120),
          child: Column(
            children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search menu items...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                            },
                            icon: const Icon(Icons.clear),
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: colorScheme.surface,
                  ),
                ),
              ),

              // Category tabs
              TabBar(
                controller: _tabController,
                isScrollable: true,
                onTap: (index) => _loadMenuItems(),
                tabs: [
                  const Tab(text: 'All'),
                  ..._categories.map((category) => Tab(text: category.name)),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          // Statistics bar
          Container(
            padding: const EdgeInsets.all(16),
            color: colorScheme.surfaceContainer,
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Items',
                    _filteredItems.length.toString(),
                    Icons.restaurant_menu,
                    colorScheme,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Available',
                    _filteredItems
                        .where((item) => item.isAvailable)
                        .length
                        .toString(),
                    Icons.check_circle,
                    colorScheme,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Featured',
                    _filteredItems
                        .where((item) => item.isFeatured)
                        .length
                        .toString(),
                    Icons.star,
                    colorScheme,
                  ),
                ),
              ],
            ),
          ),

          // Menu items grid
          Expanded(
            child: _filteredItems.isEmpty
                ? _buildEmptyState()
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: _filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = _filteredItems[index];
                      return EmployeeMenuCard(
                        menuItem: item,
                        onTap: () => _showItemDetails(item),
                        onEdit: () => _onEditItem(item),
                        onToggleAvailability: () => _onToggleAvailability(item),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: MenuQuickActions(
        onAddItem: () => showAddItemDialog(context),
        onImportMenu: () => showImportMenuDialog(context),
        onExportMenu: () => showExportMenuDialog(context),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    ColorScheme colorScheme,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
              Icon(icon, color: colorScheme.primary),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'No menu items found',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  void _showItemDetails(MenuItem item) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(item.name),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Description: ${item.description}'),
              const SizedBox(height: 8),
              Text('Price: \$${item.price.toStringAsFixed(2)}'),
              const SizedBox(height: 8),
              Text('Category: ${item.category}'),
              const SizedBox(height: 8),
              Text('Preparation Time: ${item.preparationTime} minutes'),
              const SizedBox(height: 8),
              Text('Rating: ${item.rating}/5.0'),
              if (item.ingredients.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text('Ingredients: ${item.ingredients.join(', ')}'),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              _onEditItem(item);
            },
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }
}
