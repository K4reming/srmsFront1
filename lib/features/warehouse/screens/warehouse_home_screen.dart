import 'package:flutter/material.dart';
import '../tabs/items_tab.dart';
import '../tabs/kitchen_requests_tab.dart';
import '../tabs/reorder_tab.dart';
import '../tabs/prepare_shipment_tab.dart';
import '../screens/alerts_screen.dart';
import '../models/warehouse_models.dart';
import '../widgets/responsive_warehouse_layout.dart';

class WarehouseHomeScreen extends StatefulWidget {
  const WarehouseHomeScreen({super.key});

  @override
  State<WarehouseHomeScreen> createState() => _WarehouseHomeScreenState();
}

class _WarehouseHomeScreenState extends State<WarehouseHomeScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  List<WarehouseItem> get _alertItems {
    final allItems = DummyData.items;
    return allItems.where((item) {
      final hasLowStock = item.stockLevel != StockLevel.ok;
      final isExpiringSoon = item.isExpiringSoon;
      final isExpired = item.isExpired;

      return hasLowStock || isExpiringSoon || isExpired;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Warehouse Management'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        centerTitle: true,
        elevation: 0,
        actions: [
          // Alerts button with badge
          Stack(
            children: [
              IconButton(
                onPressed: () => _showAlertsScreen(),
                icon: const Icon(Icons.notifications),
                tooltip: 'Warehouse Alerts',
              ),
              if (_alertItems.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: colorScheme.error,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      _alertItems.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: colorScheme.primary,
          unselectedLabelColor: colorScheme.onSurfaceVariant,
          indicatorColor: colorScheme.primary,
          indicatorWeight: 3,
          tabs: const [
            Tab(icon: Icon(Icons.inventory_2), text: 'Items'),
            Tab(icon: Icon(Icons.restaurant_menu), text: 'Kitchen Requests'),
            Tab(icon: Icon(Icons.shopping_cart), text: 'Reorder'),
            Tab(icon: Icon(Icons.local_shipping), text: 'Prepare Shipment'),
          ],
        ),
      ),
      body: ResponsiveWarehouseLayout(
        child: TabBarView(
          controller: _tabController,
          children: [
            const ItemsTab(),
            const KitchenRequestsTab(),
            const ReorderTab(),
            const PrepareShipmentTab(),
          ],
        ),
      ),
    );
  }

  void _showAlertsScreen() {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(builder: (context) => const AlertsScreen()),
    );
  }
}
