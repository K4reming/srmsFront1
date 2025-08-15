import 'package:flutter/material.dart';
import 'order_sections_screen.dart';

class ControllerHomeScreen extends StatefulWidget {
  const ControllerHomeScreen({super.key});

  @override
  State<ControllerHomeScreen> createState() => _ControllerHomeScreenState();
}

class _ControllerHomeScreenState extends State<ControllerHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

  // Dummy data for orders
  final List<OrderOverview> _orders = [
    OrderOverview(
      orderNumber: '1023',
      tableNumber: '12',
      timeSincePlaced: '15 min',
      sections: {
        'Grills': OrderSectionStatus.preparing,
        'Snacks': OrderSectionStatus.completed,
        'Appetizers': OrderSectionStatus.notStarted,
        'Eastern Cuisine': OrderSectionStatus.preparing,
        'Desserts': OrderSectionStatus.notStarted,
        'Beverages': OrderSectionStatus.completed,
      },
    ),
    OrderOverview(
      orderNumber: '1024',
      tableNumber: '8',
      timeSincePlaced: '8 min',
      sections: {
        'Grills': OrderSectionStatus.completed,
        'Snacks': OrderSectionStatus.completed,
        'Appetizers': OrderSectionStatus.completed,
        'Eastern Cuisine': OrderSectionStatus.completed,
        'Desserts': OrderSectionStatus.completed,
        'Beverages': OrderSectionStatus.completed,
      },
    ),
    OrderOverview(
      orderNumber: '1025',
      tableNumber: '15',
      timeSincePlaced: '3 min',
      sections: {
        'Grills': OrderSectionStatus.notStarted,
        'Snacks': OrderSectionStatus.notStarted,
        'Appetizers': OrderSectionStatus.notStarted,
        'Eastern Cuisine': OrderSectionStatus.notStarted,
        'Desserts': OrderSectionStatus.notStarted,
        'Beverages': OrderSectionStatus.notStarted,
      },
    ),
    OrderOverview(
      orderNumber: '1026',
      tableNumber: '3',
      timeSincePlaced: '22 min',
      sections: {
        'Grills': OrderSectionStatus.preparing,
        'Snacks': OrderSectionStatus.completed,
        'Appetizers': OrderSectionStatus.preparing,
        'Eastern Cuisine': OrderSectionStatus.notStarted,
        'Desserts': OrderSectionStatus.preparing,
        'Beverages': OrderSectionStatus.completed,
      },
    ),
    OrderOverview(
      orderNumber: '1027',
      tableNumber: '7',
      timeSincePlaced: '12 min',
      sections: {
        'Grills': OrderSectionStatus.completed,
        'Snacks': OrderSectionStatus.preparing,
        'Appetizers': OrderSectionStatus.completed,
        'Eastern Cuisine': OrderSectionStatus.preparing,
        'Desserts': OrderSectionStatus.notStarted,
        'Beverages': OrderSectionStatus.completed,
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final width = MediaQuery.of(context).size.width;

    final filteredOrders = _getFilteredOrders();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Enhanced App Bar with gradient
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            elevation: 0,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colorScheme.primary,
                    colorScheme.primary.withValues(alpha: 0.8),
                    colorScheme.primaryContainer,
                  ],
                ),
              ),
              child: FlexibleSpaceBar(
                title: const Text(
                  'Controller Dashboard',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        colorScheme.primary,
                        colorScheme.primary.withValues(alpha: 0.8),
                        colorScheme.primaryContainer,
                      ],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 20,
                        top: 40,
                        child: Icon(
                          Icons.dashboard_outlined,
                          size: 80,
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  onPressed: () => _showHelpDialog(context),
                  icon: const Icon(Icons.help_outline, color: Colors.white),
                  tooltip: 'Status Legend',
                ),
              ),
            ],
          ),

          // Search and filters section
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.shadow.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Find Orders',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Enhanced search bar
                  Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: colorScheme.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search by order number...',
                        hintStyle: TextStyle(
                          color: colorScheme.onSurfaceVariant,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: colorScheme.primary,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                                icon: Icon(
                                  Icons.clear,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                      ),
                      onChanged: (value) => setState(() {}),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Enhanced filter chips
                  Text(
                    'Filter by Status',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildEnhancedFilterChip(
                          'All',
                          colorScheme.primary,
                          Icons.list,
                        ),
                        const SizedBox(width: 12),
                        _buildEnhancedFilterChip(
                          'Red',
                          Colors.red,
                          Icons.circle,
                        ),
                        const SizedBox(width: 12),
                        _buildEnhancedFilterChip(
                          'Yellow',
                          Colors.orange,
                          Icons.circle,
                        ),
                        const SizedBox(width: 12),
                        _buildEnhancedFilterChip(
                          'Green',
                          Colors.green,
                          Icons.circle,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Orders grid header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Active Orders (${filteredOrders.length})',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Live',
                      style: TextStyle(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Enhanced orders grid
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _getCrossAxisCount(width),
                childAspectRatio: 1.15,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final order = filteredOrders[index];
                return _buildEnhancedOrderCard(order, colorScheme, index);
              }, childCount: filteredOrders.length),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedFilterChip(String label, Color color, IconData icon) {
    final isSelected = _selectedFilter == label;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: isSelected
            ? LinearGradient(
                colors: [color.withValues(alpha: 0.8), color],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        border: Border.all(
          color: isSelected ? color : color.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: FilterChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: isSelected ? Colors.white : color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : color,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedFilter = selected ? label : 'All';
          });
        },
        backgroundColor: Colors.transparent,
        selectedColor: Colors.transparent,
        checkmarkColor: Colors.transparent,
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }

  Widget _buildEnhancedOrderCard(
    OrderOverview order,
    ColorScheme colorScheme,
    int index,
  ) {
    final overallStatus = _getOverallStatus(order.sections);
    final statusColor = _getStatusColor(overallStatus);

    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 300 + (index * 50)),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colorScheme.surface,
                    colorScheme.surfaceContainerLowest,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: statusColor.withValues(alpha: 0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                  BoxShadow(
                    color: colorScheme.shadow.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
                border: Border.all(
                  color: statusColor.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Viewing sections for Order #${order.orderNumber} (UI only)',
                        ),
                        duration: const Duration(seconds: 2),
                        backgroundColor: statusColor,
                      ),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => OrderSectionsScreen(order: order),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header with order number and status
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: statusColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '#${order.orderNumber}',
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: statusColor,
                                    ),
                              ),
                            ),
                            Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: statusColor,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: statusColor.withValues(alpha: 0.4),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Table and time info
                        Row(
                          children: [
                            _buildInfoChip(
                              Icons.table_restaurant,
                              'Table ${order.tableNumber}',
                              colorScheme.primaryContainer,
                              colorScheme.onPrimaryContainer,
                            ),
                            const SizedBox(width: 8),
                            _buildInfoChip(
                              Icons.access_time,
                              order.timeSincePlaced,
                              colorScheme.secondaryContainer,
                              colorScheme.onSecondaryContainer,
                            ),
                          ],
                        ),

                        const Spacer(),

                        // Status text and progress indicator
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _getStatusText(overallStatus),
                              style: TextStyle(
                                color: statusColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: statusColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.arrow_forward_ios,
                                size: 12,
                                color: statusColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoChip(
    IconData icon,
    String text,
    Color bgColor,
    Color textColor,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  int _getCrossAxisCount(double width) {
    if (width < 600) return 2; // XS
    if (width < 840) return 3; // SM
    if (width < 1200) return 4; // MD
    return 5; // LG
  }

  List<OrderOverview> _getFilteredOrders() {
    var filtered = _orders.where((order) {
      // Search filter
      if (_searchController.text.isNotEmpty) {
        if (!order.orderNumber.toLowerCase().contains(
          _searchController.text.toLowerCase(),
        )) {
          return false;
        }
      }

      // Status filter
      if (_selectedFilter != 'All') {
        final overallStatus = _getOverallStatus(order.sections);
        switch (_selectedFilter) {
          case 'Red':
            return overallStatus == OrderOverallStatus.notStarted;
          case 'Yellow':
            return overallStatus == OrderOverallStatus.inProgress;
          case 'Green':
            return overallStatus == OrderOverallStatus.completed;
        }
      }

      return true;
    }).toList();

    return filtered;
  }

  OrderOverallStatus _getOverallStatus(
    Map<String, OrderSectionStatus> sections,
  ) {
    final statuses = sections.values.toList();

    if (statuses.every((status) => status == OrderSectionStatus.completed)) {
      return OrderOverallStatus.completed;
    } else if (statuses.every(
      (status) => status == OrderSectionStatus.notStarted,
    )) {
      return OrderOverallStatus.notStarted;
    } else {
      return OrderOverallStatus.inProgress;
    }
  }

  Color _getStatusColor(OrderOverallStatus status) {
    switch (status) {
      case OrderOverallStatus.notStarted:
        return Colors.red;
      case OrderOverallStatus.inProgress:
        return Colors.orange;
      case OrderOverallStatus.completed:
        return Colors.green;
    }
  }

  String _getStatusText(OrderOverallStatus status) {
    switch (status) {
      case OrderOverallStatus.notStarted:
        return 'Not Started';
      case OrderOverallStatus.inProgress:
        return 'In Progress';
      case OrderOverallStatus.completed:
        return 'Completed';
    }
  }

  void _showHelpDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Status Legend'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLegendItem(Colors.red, 'Not Started', 'All sections pending'),
            const SizedBox(height: 8),
            _buildLegendItem(
              Colors.orange,
              'In Progress',
              'Mixed section statuses',
            ),
            const SizedBox(height: 8),
            _buildLegendItem(Colors.green, 'Completed', 'All sections done'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color color, String title, String description) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(
                description,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

// Data models
enum OrderSectionStatus { notStarted, preparing, completed }

enum OrderOverallStatus { notStarted, inProgress, completed }

class OrderOverview {
  final String orderNumber;
  final String tableNumber;
  final String timeSincePlaced;
  final Map<String, OrderSectionStatus> sections;

  OrderOverview({
    required this.orderNumber,
    required this.tableNumber,
    required this.timeSincePlaced,
    required this.sections,
  });
}
