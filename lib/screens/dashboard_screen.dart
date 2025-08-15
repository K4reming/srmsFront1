import 'package:flutter/material.dart';
import '../models/dining_models.dart';
import '../utils/mock_data_service.dart';
import '../utils/table_utils.dart';
import '../widgets/dining_table_card.dart';
import '../widgets/dining_merge_bar.dart';
import '../widgets/dining_edit_table_sheet.dart';
import 'table_details_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late List<DiningTable> _tables;
  String _searchQuery = '';
  TableStatus? _selectedFilter;
  bool _isMergeMode = false;
  final Set<String> _selectedTableIds = {};
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tables = MockDataService.getMockTables();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DiningTable> get _filteredTables {
    return _tables.where((table) {
      // Hide child tables
      if (table.isHidden) return false;

      // Search filter
      if (_searchQuery.isNotEmpty) {
        if (!table.name.toLowerCase().contains(_searchQuery.toLowerCase())) {
          return false;
        }
      }

      // Status filter
      if (_selectedFilter != null && table.status != _selectedFilter) {
        return false;
      }

      return true;
    }).toList();
  }

  void _toggleMergeMode() {
    setState(() {
      _isMergeMode = !_isMergeMode;
      _selectedTableIds.clear();
    });
  }

  void _onTableSelected(String tableId, bool selected) {
    setState(() {
      if (selected) {
        if (_selectedTableIds.length < 2) {
          _selectedTableIds.add(tableId);
        }
      } else {
        _selectedTableIds.remove(tableId);
      }
    });
  }

  void _mergeTables() {
    if (_selectedTableIds.length != 2) return;

    final tableIds = _selectedTableIds.toList();
    final parentId = tableIds[0];
    final childId = tableIds[1];

    setState(() {
      // Find parent and child tables
      final parentIndex = _tables.indexWhere((t) => t.id == parentId);
      final childIndex = _tables.indexWhere((t) => t.id == childId);

      if (parentIndex != -1 && childIndex != -1) {
        // Update parent table
        _tables[parentIndex] = _tables[parentIndex].copyWith(
          mergedChildren: [..._tables[parentIndex].mergedChildren, childId],
        );

        // Update child table
        _tables[childIndex] = _tables[childIndex].copyWith(
          isHidden: true,
          mergedWith: parentId,
        );

        // Add history entries
        final now = DateTime.now();
        _tables[parentIndex].history.add(
          TableHistoryEntry(
            id: TableUtils.generateId('H'),
            timestamp: now,
            type: HistoryEntryType.statusChange,
            description: 'Merged with ${_tables[childIndex].name}',
          ),
        );
      }

      _selectedTableIds.clear();
      _isMergeMode = false;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Tables merged successfully')));
  }

  void _splitTable(String tableId) {
    setState(() {
      final tableIndex = _tables.indexWhere((t) => t.id == tableId);
      if (tableIndex != -1) {
        final table = _tables[tableIndex];

        // Restore child tables
        for (String childId in table.mergedChildren) {
          final childIndex = _tables.indexWhere((t) => t.id == childId);
          if (childIndex != -1) {
            _tables[childIndex] = _tables[childIndex].copyWith(
              isHidden: false,
              mergedWith: null,
            );
          }
        }

        // Update parent table
        _tables[tableIndex] = table.copyWith(mergedChildren: []);

        // Add history entry
        _tables[tableIndex].history.add(
          TableHistoryEntry(
            id: TableUtils.generateId('H'),
            timestamp: DateTime.now(),
            type: HistoryEntryType.statusChange,
            description: 'Split merged tables',
          ),
        );
      }
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Tables split successfully')));
  }

  void _updateTableChairs(String tableId, int newChairs) {
    setState(() {
      final index = _tables.indexWhere((t) => t.id == tableId);
      if (index != -1) {
        _tables[index] = _tables[index].copyWith(chairs: newChairs);
      }
    });
  }

  void _editTable(DiningTable table) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => DiningEditTableSheet(
        table: table,
        allTables: _tables,
        onSave: (updatedTable) {
          setState(() {
            final index = _tables.indexWhere((t) => t.id == updatedTable.id);
            if (index != -1) {
              _tables[index] = updatedTable;
            }
          });
        },
        onSplit: _splitTable,
      ),
    );
  }

  void _viewTableDetails(DiningTable table) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => TableDetailsScreen(
          table: table,
          allTables: _tables,
          onTableUpdated: (updatedTable) {
            setState(() {
              final index = _tables.indexWhere((t) => t.id == updatedTable.id);
              if (index != -1) {
                _tables[index] = updatedTable;
              }
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredTables = _filteredTables;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dining Hall Manager'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: Icon(_isMergeMode ? Icons.close : Icons.merge),
            onPressed: _toggleMergeMode,
            tooltip: _isMergeMode ? 'Exit merge mode' : 'Enter merge mode',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and filters
          Container(
            padding: const EdgeInsets.all(12),
            color: Theme.of(context).colorScheme.surface,
            child: Column(
              children: [
                // Search bar
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search tables...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 20),
                            onPressed: () {
                              setState(() {
                                _searchController.clear();
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
                const SizedBox(height: 8),

                // Filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: Text(
                          'All',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        selected: _selectedFilter == null,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = selected ? null : _selectedFilter;
                          });
                        },
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                      const SizedBox(width: 6),
                      ...TableStatus.values.map(
                        (status) => Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: FilterChip(
                            label: Text(
                              TableUtils.getStatusText(status),
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                            selected: _selectedFilter == status,
                            onSelected: (selected) {
                              setState(() {
                                _selectedFilter = selected ? status : null;
                              });
                            },
                            avatar: CircleAvatar(
                              backgroundColor: TableUtils.getStatusColor(
                                status,
                              ),
                              radius: 5,
                            ),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Statistics bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  'Total',
                  '${filteredTables.length}',
                  Icons.table_restaurant,
                ),
                _buildStatItem(
                  'Available',
                  '${filteredTables.where((t) => t.status == TableStatus.available).length}',
                  Icons.check_circle,
                  color: Colors.green,
                ),
                _buildStatItem(
                  'Occupied',
                  '${filteredTables.where((t) => t.status == TableStatus.occupied).length}',
                  Icons.people,
                  color: Colors.red,
                ),
                _buildStatItem(
                  'Reserved',
                  '${filteredTables.where((t) => t.status == TableStatus.reserved).length}',
                  Icons.schedule,
                  color: Colors.orange,
                ),
              ],
            ),
          ),

          // Tables grid
          Expanded(
            child: filteredTables.isEmpty
                ? Center(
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
                          'No tables found',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try adjusting your search or filters',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: _getCrossAxisCount(context),
                      childAspectRatio: _getChildAspectRatio(context),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: filteredTables.length,
                    itemBuilder: (context, index) {
                      final table = filteredTables[index];
                      final isSelected = _selectedTableIds.contains(table.id);
                      final canSelect =
                          _isMergeMode && TableUtils.canSelectForMerge(table);

                      return DiningTableCard(
                        table: table,
                        allTables: _tables,
                        isMergeMode: _isMergeMode,
                        isSelected: isSelected,
                        canSelect: canSelect,
                        onSelected: _onTableSelected,
                        onChairsChanged: _updateTableChairs,
                        onEdit: () => _editTable(table),
                        onDetails: () => _viewTableDetails(table),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomSheet: _isMergeMode && _selectedTableIds.isNotEmpty
          ? DiningMergeBar(
              selectedTables: _selectedTableIds
                  .map((id) => _tables.firstWhere((t) => t.id == id))
                  .toList(),
              onMerge: _mergeTables,
              onCancel: () {
                setState(() {
                  _selectedTableIds.clear();
                });
              },
            )
          : null,
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) {
      return 2; // Mobile: 2 columns
    } else if (width < 900) {
      return 3; // Small tablet: 3 columns
    } else {
      return 4; // Large tablet/desktop: 4 columns
    }
  }

  double _getChildAspectRatio(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) {
      return 0.9; // Mobile: slightly taller cards
    } else {
      return 0.85; // Tablet: standard aspect ratio
    }
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon, {
    Color? color,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: color ?? Theme.of(context).colorScheme.primary,
          size: 16,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
