import 'package:flutter/material.dart';
import '../models/waiter_models.dart';
import '../models/dummy_data.dart';
import '../widgets/table_card.dart';
import 'table_orders_screen.dart';

class TablesTab extends StatefulWidget {
  final VoidCallback onHelpRequestUpdate;

  const TablesTab({super.key, required this.onHelpRequestUpdate});

  @override
  State<TablesTab> createState() => _TablesTabState();
}

class _TablesTabState extends State<TablesTab> {
  List<RestaurantTable> _tables = [];
  List<int> _selectedTableIds = [];

  @override
  void initState() {
    super.initState();
    _loadTables();
  }

  void _loadTables() {
    setState(() {
      _tables = WaiterDummyData.tables;
    });
  }

  void _toggleTableSelection(int tableId) {
    setState(() {
      if (_selectedTableIds.contains(tableId)) {
        _selectedTableIds.remove(tableId);
      } else {
        _selectedTableIds.add(tableId);
      }
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedTableIds.clear();
    });
  }

  void _mergeTables() {
    if (_selectedTableIds.length == 2) {
      // Visual-only merge
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Tables ${_selectedTableIds.join(" and ")} merged (UI-only)',
          ),
        ),
      );
      _clearSelection();
    }
  }

  void _navigateToTableOrders(int tableId) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => TableOrdersScreen(tableId: tableId),
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1200) return 6; // LG
    if (width >= 900) return 4; // MD
    if (width >= 600) return 3; // SM
    return 2; // XS
  }

  @override
  Widget build(BuildContext context) {
    final helpRequestTables = WaiterDummyData.helpRequests
        .map((r) => r.tableId)
        .toList();

    return Scaffold(
      body: Column(
        children: [
          // Selection toolbar
          if (_selectedTableIds.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Row(
                children: [
                  Text(
                    '${_selectedTableIds.length} selected',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  if (_selectedTableIds.length == 2)
                    ElevatedButton.icon(
                      onPressed: _mergeTables,
                      icon: const Icon(Icons.merge),
                      label: const Text('Merge'),
                    ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: _clearSelection,
                    child: const Text('Clear'),
                  ),
                ],
              ),
            ),

          // Tables grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _getCrossAxisCount(context),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),
                itemCount: _tables.length,
                itemBuilder: (context, index) {
                  final table = _tables[index];
                  return TableCard(
                    table: table,
                    isSelected: _selectedTableIds.contains(table.id),
                    hasHelpRequest: helpRequestTables.contains(table.id),
                    onTap: () => _navigateToTableOrders(table.id),
                    onLongPress: () => _toggleTableSelection(table.id),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
