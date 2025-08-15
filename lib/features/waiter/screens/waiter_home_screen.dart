import 'package:flutter/material.dart';
import '../models/dummy_data.dart';
import 'tables_tab.dart';
import 'active_orders_tab.dart';
import 'help_requests_tab.dart';

class WaiterHomeScreen extends StatefulWidget {
  const WaiterHomeScreen({super.key});

  @override
  State<WaiterHomeScreen> createState() => _WaiterHomeScreenState();
}

class _WaiterHomeScreenState extends State<WaiterHomeScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _helpRequestCount = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _updateHelpRequestCount();
  }

  void _updateHelpRequestCount() {
    setState(() {
      _helpRequestCount = WaiterDummyData.helpRequests.length;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Waiter'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: true,
        elevation: 2,
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  _tabController.animateTo(2); // Navigate to Help Requests tab
                },
                icon: const Icon(Icons.notifications),
              ),
              if (_helpRequestCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '$_helpRequestCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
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
          tabs: const [
            Tab(icon: Icon(Icons.table_restaurant), text: 'Tables'),
            Tab(icon: Icon(Icons.receipt_long), text: 'Active Orders'),
            Tab(icon: Icon(Icons.help_outline), text: 'Help Requests'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          TablesTab(onHelpRequestUpdate: _updateHelpRequestCount),
          const ActiveOrdersTab(),
          HelpRequestsTab(onHelpRequestUpdate: _updateHelpRequestCount),
        ],
      ),
    );
  }
}
