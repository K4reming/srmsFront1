import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';
import '../widgets/warehouse_stats_strip.dart';
import '../widgets/items_filter_bar.dart';
import '../widgets/item_card.dart';
import '../sheets/item_detail_sheet.dart';
import '../screens/add_item_screen.dart';

class ItemsTab extends StatefulWidget {
  const ItemsTab({super.key});

  @override
  State<ItemsTab> createState() => _ItemsTabState();
}

class _ItemsTabState extends State<ItemsTab> {
  String _searchQuery = '';
  ItemCategory _selectedCategory = ItemCategory.all;
  StorageSection _selectedSection = StorageSection.all;
  String _sortBy = 'Name';

  List<WarehouseItem> get _filteredItems {
    var items = WarehouseDummyData.getItems();

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      items = items
          .where(
            (item) =>
                item.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                item.sku.toLowerCase().contains(_searchQuery.toLowerCase()),
          )
          .toList();
    }

    // Apply category filter
    if (_selectedCategory != ItemCategory.all) {
      items = items
          .where((item) => item.category == _selectedCategory)
          .toList();
    }

    // Apply section filter
    if (_selectedSection != StorageSection.all) {
      items = items.where((item) => item.section == _selectedSection).toList();
    }

    // Apply sorting
    switch (_sortBy) {
      case 'Name':
        items.sort((a, b) => a.name.compareTo(b.name));
        break;
      case 'Quantity':
        items.sort((a, b) => b.currentQty.compareTo(a.currentQty));
        break;
      case 'Expiry':
        items.sort((a, b) => a.expiryDate.compareTo(b.expiryDate));
        break;
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 840;
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        children: [
          // Stats strip
          const WarehouseStatsStrip(),

          // Filter bar
          ItemsFilterBar(
            searchQuery: _searchQuery,
            selectedCategory: _selectedCategory,
            selectedSection: _selectedSection,
            sortBy: _sortBy,
            onSearchChanged: (query) => setState(() => _searchQuery = query),
            onCategoryChanged: (category) =>
                setState(() => _selectedCategory = category),
            onSectionChanged: (section) =>
                setState(() => _selectedSection = section),
            onSortChanged: (sort) => setState(() => _sortBy = sort),
          ),

          // Items list/grid
          Expanded(child: _buildItemsList(isTablet)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddItemScreen(),
        icon: const Icon(Icons.add),
        label: const Text('Add Item'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
      ),
    );
  }

  Widget _buildItemsList(bool isTablet) {
    final items = _filteredItems;

    if (items.isEmpty) {
      return _buildEmptyState();
    }

    if (isTablet) {
      return _buildItemsGrid(items);
    } else {
      return _buildItemsListView(items);
    }
  }

  Widget _buildItemsGrid(List<WarehouseItem> items) {
    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount;

    if (screenWidth < 600) {
      crossAxisCount = 2;
    } else if (screenWidth < 840) {
      crossAxisCount = 3;
    } else if (screenWidth < 1200) {
      crossAxisCount = 4;
    } else {
      crossAxisCount = 5;
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 0.8,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => ItemCard(
        item: items[index],
        onTap: () => _showItemDetail(items[index]),
      ),
    );
  }

  Widget _buildItemsListView(List<WarehouseItem> items) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: ItemCard(
          item: items[index],
          isListView: true,
          onTap: () => _showItemDetail(items[index]),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 16),
            Text(
              'No items found',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your filters or search terms',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant.withValues(
                  alpha: 0.7,
                ),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showItemDetail(WarehouseItem item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ItemDetailSheet(item: item),
    );
  }

  void _showAddItemScreen() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const AddItemScreen()),
    );

    // If item was added successfully, refresh the list (UI only)
    if (result == true) {
      setState(() {
        // In a real app, this would refresh from the backend
      });
    }
  }
}
