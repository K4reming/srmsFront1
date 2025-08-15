import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';

class ReorderTab extends StatefulWidget {
  const ReorderTab({super.key});

  @override
  State<ReorderTab> createState() => _ReorderTabState();
}

class _ReorderTabState extends State<ReorderTab> {
  String _searchQuery = '';
  StockLevel? _selectedLevel;
  bool _sortByCritical = true;

  List<WarehouseItem> get _lowStockItems {
    return DummyData.items
        .where((item) => item.stockLevel != StockLevel.ok)
        .toList();
  }

  List<WarehouseItem> get _filteredItems {
    var items = List<WarehouseItem>.from(_lowStockItems);

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      items = items
          .where(
            (item) =>
                item.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                item.sku.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                item.supplier.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Filter by stock level
    if (_selectedLevel != null) {
      items = items.where((item) => item.stockLevel == _selectedLevel).toList();
    }

    // Sort by critical items first if enabled
    if (_sortByCritical) {
      items.sort((a, b) {
        if (a.stockLevel == StockLevel.critical &&
            b.stockLevel != StockLevel.critical)
          return -1;
        if (a.stockLevel != StockLevel.critical &&
            b.stockLevel == StockLevel.critical)
          return 1;
        return a.suggestedOrderQty.compareTo(b.suggestedOrderQty);
      });
    } else {
      // Sort by suggested order quantity (highest first)
      items.sort((a, b) => b.suggestedOrderQty.compareTo(a.suggestedOrderQty));
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        // Search and filters
        Container(
          padding: const EdgeInsets.all(16),
          color: colorScheme.surface,
          child: Column(
            children: [
              // Search bar
              TextField(
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: 'Search items to reorder...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: colorScheme.surfaceContainerHighest,
                ),
              ),
              const SizedBox(height: 12),

              // Filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    // Stock level filter
                    FilterChip(
                      label: Text(_selectedLevel?.name ?? 'All Levels'),
                      selected: _selectedLevel != null,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _showLevelFilter();
                          } else {
                            _selectedLevel = null;
                          }
                        });
                      },
                    ),
                    const SizedBox(width: 8),

                    // Critical first toggle
                    FilterChip(
                      label: const Text('Critical First'),
                      selected: _sortByCritical,
                      onSelected: (selected) {
                        setState(() => _sortByCritical = selected);
                      },
                    ),
                    const SizedBox(width: 8),

                    // Clear filters
                    if (_selectedLevel != null || !_sortByCritical)
                      ActionChip(
                        label: const Text('Clear'),
                        onPressed: () {
                          setState(() {
                            _selectedLevel = null;
                            _sortByCritical = true;
                          });
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Stats header
        Container(
          padding: const EdgeInsets.all(16),
          color: colorScheme.errorContainer.withValues(alpha: 0.3),
          child: Row(
            children: [
              Icon(Icons.warning, color: colorScheme.error, size: 20),
              const SizedBox(width: 8),
              Text(
                '${_lowStockItems.length} items need reordering',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: _lowStockItems.isNotEmpty
                    ? () => _reorderAllItems()
                    : null,
                icon: const Icon(Icons.shopping_cart, size: 16),
                label: const Text('Reorder All'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.error,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Items list
        Expanded(
          child: _filteredItems.isEmpty
              ? _buildEmptyState()
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredItems.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = _filteredItems[index];
                    return _ReorderItemCard(
                      item: item,
                      onReorder: (qty) => _reorderItem(item, qty),
                    );
                  },
                ),
        ),
      ],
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
            Icons.inventory_2,
            size: 64,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 16),
          Text(
            _searchQuery.isNotEmpty || _selectedLevel != null
                ? 'No items found'
                : 'All items are well stocked!',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _searchQuery.isNotEmpty || _selectedLevel != null
                ? 'Try adjusting your filters'
                : 'Items that need reordering will appear here',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  void _showLevelFilter() {
    showModalBottomSheet<StockLevel>(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter by Stock Level',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Critical Stock'),
              leading: Icon(Icons.dangerous, color: Colors.red),
              onTap: () {
                setState(() => _selectedLevel = StockLevel.critical);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Low Stock'),
              leading: Icon(Icons.warning, color: Colors.orange),
              onTap: () {
                setState(() => _selectedLevel = StockLevel.low);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _reorderItem(WarehouseItem item, double quantity) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Ordered ${quantity.toStringAsFixed(1)} ${item.unit} of ${item.name} (UI only)',
        ),
        action: SnackBarAction(label: 'Undo', onPressed: () {}),
      ),
    );
  }

  void _reorderAllItems() {
    final totalItems = _lowStockItems.length;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Initiated reorder for $totalItems items (UI only)'),
        action: SnackBarAction(label: 'View Orders', onPressed: () {}),
      ),
    );
  }
}

class _ReorderItemCard extends StatefulWidget {
  final WarehouseItem item;
  final void Function(double) onReorder;

  const _ReorderItemCard({required this.item, required this.onReorder});

  @override
  State<_ReorderItemCard> createState() => _ReorderItemCardState();
}

class _ReorderItemCardState extends State<_ReorderItemCard> {
  late double _orderQuantity;

  @override
  void initState() {
    super.initState();
    _orderQuantity = widget.item.suggestedOrderQty;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: widget.item.stockLevel == StockLevel.critical
              ? colorScheme.error.withValues(alpha: 0.5)
              : colorScheme.outline.withValues(alpha: 0.2),
          width: widget.item.stockLevel == StockLevel.critical ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                if (widget.item.stockLevel == StockLevel.critical)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.error,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'CRITICAL',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                if (widget.item.stockLevel == StockLevel.critical)
                  const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.item.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: widget.item.stockLevel == StockLevel.critical
                        ? colorScheme.error.withValues(alpha: 0.1)
                        : Colors.orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.item.stockLevel == StockLevel.critical
                        ? 'CRITICAL'
                        : 'LOW STOCK',
                    style: TextStyle(
                      color: widget.item.stockLevel == StockLevel.critical
                          ? colorScheme.error
                          : Colors.orange.shade700,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Stock info
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _buildStockInfo(
                          'Current',
                          '${widget.item.currentQty.toStringAsFixed(1)} ${widget.item.unit}',
                        ),
                      ),
                      Expanded(
                        child: _buildStockInfo(
                          'Minimum',
                          '${widget.item.minQty.toStringAsFixed(1)} ${widget.item.unit}',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _buildStockInfo(
                          'Supplier',
                          widget.item.supplier,
                        ),
                      ),
                      Expanded(
                        child: _buildStockInfo(
                          'Location',
                          '${widget.item.section.name.toUpperCase()}-${widget.item.aisle}',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Order controls
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Suggested Order Quantity',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.surface,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: colorScheme.outline.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${_orderQuantity.toStringAsFixed(1)} ${widget.item.unit}',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  InkWell(
                                    onTap: () =>
                                        setState(() => _orderQuantity += 1),
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: colorScheme.primary.withValues(
                                          alpha: 0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Icon(
                                        Icons.add,
                                        size: 16,
                                        color: colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  InkWell(
                                    onTap: () {
                                      if (_orderQuantity > 1) {
                                        setState(() => _orderQuantity -= 1);
                                      }
                                    },
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: colorScheme.primary.withValues(
                                          alpha: 0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Icon(
                                        Icons.remove,
                                        size: 16,
                                        color: colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: () => widget.onReorder(_orderQuantity),
                        icon: const Icon(Icons.shopping_cart, size: 16),
                        label: const Text('Order'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              widget.item.stockLevel == StockLevel.critical
                              ? colorScheme.error
                              : colorScheme.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStockInfo(String label, String value) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
