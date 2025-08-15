import 'package:flutter/material.dart';
import '../models/cook_models.dart';
import '../data/cooks_board_dummy_data.dart';
import '../widgets/cook_header.dart';
import '../widgets/task_card.dart';
import '../widgets/task_detail_sheet.dart';
import 'warehouse_request_screen.dart';

class CooksBoardScreen extends StatefulWidget {
  const CooksBoardScreen({super.key});

  @override
  State<CooksBoardScreen> createState() => _CooksBoardScreenState();
}

class _CooksBoardScreenState extends State<CooksBoardScreen> {
  final TextEditingController _searchController = TextEditingController();

  // In-memory state
  List<Cook> _cooks = [];
  List<CookTask> _unassignedTasks = [];

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchController.addListener(_applyFilters);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadData() {
    setState(() {
      _cooks = CooksBoardDummyData.getAllCooks();
      _unassignedTasks = CooksBoardDummyData.getUnassignedTasks();
    });
  }

  void _applyFilters() {
    setState(() {
      // This will trigger a rebuild with current filter state
    });
  }

  List<Cook> get _filteredCooks {
    return _cooks.map((cook) {
      var filteredTasks = cook.tasks;

      // Apply search filter
      if (_searchController.text.isNotEmpty) {
        filteredTasks = filteredTasks
            .where(
              (task) =>
                  task.dishName.toLowerCase().contains(
                    _searchController.text.toLowerCase(),
                  ) ||
                  task.orderNumber.contains(_searchController.text) ||
                  task.tableNumber.toLowerCase().contains(
                    _searchController.text.toLowerCase(),
                  ),
            )
            .toList();
      }

      return cook.copyWith(tasks: filteredTasks);
    }).toList();
  }

  List<CookTask> get _filteredUnassignedTasks {
    var filtered = List<CookTask>.from(_unassignedTasks);

    // Apply search filter
    if (_searchController.text.isNotEmpty) {
      filtered = filtered
          .where(
            (task) =>
                task.dishName.toLowerCase().contains(
                  _searchController.text.toLowerCase(),
                ) ||
                task.orderNumber.contains(_searchController.text) ||
                task.tableNumber.toLowerCase().contains(
                  _searchController.text.toLowerCase(),
                ),
          )
          .toList();
    }

    return filtered;
  }

  void _assignTaskToCook(CookTask task, Cook cook) {
    setState(() {
      // Remove from unassigned
      _unassignedTasks.removeWhere((t) => t.id == task.id);

      // Add to target cook with in-progress status
      final cookIndex = _cooks.indexWhere((c) => c.id == cook.id);
      if (cookIndex != -1) {
        final updatedTask = task.copyWith(
          assignedToCook: cook.id,
          status: TaskStatus.inProgress,
        );
        _cooks[cookIndex] = _cooks[cookIndex].copyWith(
          tasks: [..._cooks[cookIndex].tasks, updatedTask],
        );
      }
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Assigned to ${cook.name}')));
  }

  void _transferTask(CookTask task, Cook targetCook) {
    setState(() {
      // Find and remove task from current cook
      for (int i = 0; i < _cooks.length; i++) {
        final cookTasks = _cooks[i].tasks;
        final taskIndex = cookTasks.indexWhere((t) => t.id == task.id);
        if (taskIndex != -1) {
          // Remove from current cook
          final updatedTasks = List<CookTask>.from(cookTasks)
            ..removeAt(taskIndex);
          _cooks[i] = _cooks[i].copyWith(tasks: updatedTasks);
          break;
        }
      }

      // Add to target cook
      final targetIndex = _cooks.indexWhere((c) => c.id == targetCook.id);
      if (targetIndex != -1) {
        final updatedTask = task.copyWith(
          assignedToCook: targetCook.id,
          assignedAt: DateTime.now(),
        );
        _cooks[targetIndex] = _cooks[targetIndex].copyWith(
          tasks: [..._cooks[targetIndex].tasks, updatedTask],
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Task transferred to ${targetCook.name}')),
    );
  }

  void _updateTaskStatus(CookTask task, TaskStatus newStatus) {
    setState(() {
      // Find and update task status in assigned cook or unassigned list
      bool updated = false;

      // Check in assigned tasks
      for (int i = 0; i < _cooks.length && !updated; i++) {
        final cookTasks = _cooks[i].tasks;
        final taskIndex = cookTasks.indexWhere((t) => t.id == task.id);
        if (taskIndex != -1) {
          final updatedTasks = List<CookTask>.from(cookTasks);
          updatedTasks[taskIndex] = updatedTasks[taskIndex].copyWith(
            status: newStatus,
          );
          _cooks[i] = _cooks[i].copyWith(tasks: updatedTasks);
          updated = true;
        }
      }

      // Check in unassigned tasks
      if (!updated) {
        final taskIndex = _unassignedTasks.indexWhere((t) => t.id == task.id);
        if (taskIndex != -1) {
          _unassignedTasks[taskIndex] = _unassignedTasks[taskIndex].copyWith(
            status: newStatus,
          );
        }
      }
    });

    String statusMessage;
    switch (newStatus) {
      case TaskStatus.inProgress:
        statusMessage = 'Task started';
        break;
      case TaskStatus.ready:
        statusMessage = 'Task marked as ready';
        break;
      case TaskStatus.notStarted:
        statusMessage = 'Task reset';
        break;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(statusMessage)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cooks Tasks Board'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.all(16),
            color: colorScheme.surface,
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by dish name, order #, or table...',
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
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),

          // Main content area
          Expanded(
            child: Row(
              children: [
                // Left side - Unassigned tasks (20%)
                Expanded(
                  flex: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLowest,
                      border: Border(
                        right: BorderSide(
                          color: colorScheme.outline.withValues(alpha: 0.2),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Unassigned header
                        Container(
                          height: 70,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainer,
                            border: Border(
                              bottom: BorderSide(
                                color: colorScheme.outline.withValues(
                                  alpha: 0.2,
                                ),
                                width: 1,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: colorScheme.secondaryContainer,
                                child: Icon(
                                  Icons.assignment,
                                  color: colorScheme.onSecondaryContainer,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Unassigned Tasks',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.secondaryContainer,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${_filteredUnassignedTasks.length}',
                                  style: TextStyle(
                                    color: colorScheme.onSecondaryContainer,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Unassigned tasks list
                        Expanded(
                          child: _filteredUnassignedTasks.isEmpty
                              ? _buildEmptyUnassigned()
                              : ListView.builder(
                                  padding: const EdgeInsets.all(8),
                                  itemCount: _filteredUnassignedTasks.length,
                                  itemBuilder: (context, index) {
                                    final task =
                                        _filteredUnassignedTasks[index];
                                    return _buildDraggableTaskCard(task);
                                  },
                                ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Middle - Tasks assigned to cooks (50%)
                Expanded(
                  flex: 5,
                  child: Column(
                    children: [
                      // Cook headers (sticky)
                      Container(
                        height: 70,
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          border: Border(
                            bottom: BorderSide(
                              color: colorScheme.outline.withValues(alpha: 0.2),
                              width: 1,
                            ),
                            right: BorderSide(
                              color: colorScheme.outline.withValues(alpha: 0.2),
                              width: 1,
                            ),
                          ),
                        ),
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          itemCount: _filteredCooks.length,
                          separatorBuilder: (context, index) => Container(
                            width: 1,
                            color: colorScheme.surfaceContainerHighest,
                            margin: const EdgeInsets.symmetric(vertical: 8),
                          ),
                          itemBuilder: (context, index) {
                            final cook = _filteredCooks[index];
                            return CookHeader(cook: cook);
                          },
                        ),
                      ),

                      // Tasks columns
                      Expanded(
                        child: _filteredCooks.isEmpty
                            ? _buildEmptyState()
                            : ListView.separated(
                                scrollDirection: Axis.horizontal,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                itemCount: _filteredCooks.length,
                                separatorBuilder: (context, index) => Container(
                                  width: 1,
                                  color: colorScheme.surfaceContainerHighest,
                                ),
                                itemBuilder: (context, index) {
                                  final cook = _filteredCooks[index];
                                  return _buildCookColumn(cook);
                                },
                              ),
                      ),
                    ],
                  ),
                ),
                // Right 30% - Logged-in cooks status
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainer,
                      border: Border(
                        left: BorderSide(
                          color: colorScheme.outline.withValues(alpha: 0.2),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Header
                        Container(
                          height: 70,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: colorScheme.outline.withValues(
                                  alpha: 0.2,
                                ),
                                width: 1,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.people,
                                color: colorScheme.onSurfaceVariant,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Logged-in Cooks',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Cooks status cards
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: _cooks.length,
                            itemBuilder: (context, index) {
                              return _buildCookStatusCard(_cooks[index]);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const WarehouseRequestScreen(),
            ),
          );
        },
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: const Icon(Icons.warehouse),
      ),
    );
  }

  Widget _buildDraggableTaskCard(CookTask task) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Draggable<CookTask>(
      data: task,
      feedback: Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 200,
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Opacity(
            opacity: 0.8,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${task.orderNumber} • ${task.tableNumber}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task.dishName,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.5,
        child: TaskCard(
          task: task,
          onTap: () => TaskDetailSheet.show(
            context,
            task,
            availableCooks: _cooks,
            onTransfer: (cook) => _transferTask(task, cook),
            onStatusChange: (status) => _updateTaskStatus(task, status),
          ),
        ),
      ),
      child: TaskCard(
        task: task,
        onTap: () => TaskDetailSheet.show(
          context,
          task,
          availableCooks: _cooks,
          onTransfer: (cook) => _transferTask(task, cook),
          onStatusChange: (status) => _updateTaskStatus(task, status),
        ),
      ),
    );
  }

  Widget _buildEmptyUnassigned() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.assignment_outlined,
            size: 48,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 8),
          Text(
            'No unassigned tasks',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCookColumn(Cook cook) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DragTarget<CookTask>(
      onAcceptWithDetails: (details) {
        _assignTaskToCook(details.data, cook);
      },
      builder: (context, candidateData, rejectedData) {
        final isHighlighted = candidateData.isNotEmpty;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 320,
          decoration: BoxDecoration(
            color: isHighlighted
                ? colorScheme.primaryContainer.withValues(alpha: 0.3)
                : null,
          ),
          padding: const EdgeInsets.all(8),
          child: cook.tasks.isEmpty
              ? _buildEmptyColumn('No tasks assigned')
              : ListView.builder(
                  itemCount: cook.tasks.length,
                  itemBuilder: (context, index) {
                    final task = cook.tasks[index];
                    return TaskCard(
                      task: task,
                      onTap: () => TaskDetailSheet.show(
                        context,
                        task,
                        availableCooks: _cooks,
                        onTransfer: (cook) => _transferTask(task, cook),
                        onStatusChange: (status) =>
                            _updateTaskStatus(task, status),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }

  Widget _buildCookStatusCard(Cook cook) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cook info row
              Row(
                children: [
                  // Avatar with status dot
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: colorScheme.primaryContainer,
                        child: Text(
                          cook.initials,
                          style: TextStyle(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      // Status dot
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: _getStatusColor(cook.status),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: colorScheme.surface,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 12),

                  // Cook details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cook.name,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _getStatusText(cook.status),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: _getStatusColor(cook.status),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Task count and status info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tasks: ${cook.tasks.length}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(
                        cook.status,
                      ).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _getStatusLabel(cook.status),
                      style: TextStyle(
                        color: _getStatusColor(cook.status),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyColumn(String message) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.task_alt,
            size: 48,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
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
          Icon(Icons.search_off, size: 64, color: colorScheme.onSurfaceVariant),
          const SizedBox(height: 16),
          Text(
            'No tasks found',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(CookStatus status) {
    switch (status) {
      case CookStatus.free:
        return Colors.green;
      case CookStatus.light:
        return Colors.yellow.shade700;
      case CookStatus.busy:
        return Colors.orange;
      case CookStatus.overloaded:
        return Colors.red;
    }
  }

  String _getStatusText(CookStatus status) {
    switch (status) {
      case CookStatus.free:
        return 'Available - Free';
      case CookStatus.light:
        return 'Can handle more tasks';
      case CookStatus.busy:
        return 'Busy - Limited capacity';
      case CookStatus.overloaded:
        return 'Very busy';
    }
  }

  String _getStatusLabel(CookStatus status) {
    switch (status) {
      case CookStatus.free:
        return 'FREE';
      case CookStatus.light:
        return 'LIGHT';
      case CookStatus.busy:
        return 'BUSY';
      case CookStatus.overloaded:
        return 'OVERLOADED';
    }
  }
}
