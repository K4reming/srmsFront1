import 'package:flutter/material.dart';
import '../models/dining_models.dart';
import '../utils/table_utils.dart';

class DiningEditTableSheet extends StatefulWidget {
  final DiningTable table;
  final List<DiningTable> allTables;
  final void Function(DiningTable) onSave;
  final void Function(String) onSplit;

  const DiningEditTableSheet({
    super.key,
    required this.table,
    required this.allTables,
    required this.onSave,
    required this.onSplit,
  });

  @override
  State<DiningEditTableSheet> createState() => _DiningEditTableSheetState();
}

class _DiningEditTableSheetState extends State<DiningEditTableSheet> {
  late TextEditingController _nameController;
  late TextEditingController _notesController;
  late TableStatus _selectedStatus;
  late int _chairs;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.table.name);
    _notesController = TextEditingController(text: widget.table.notes);
    _selectedStatus = widget.table.status;
    _chairs = widget.table.chairs;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final updatedTable = widget.table.copyWith(
        name: _nameController.text.trim(),
        notes: _notesController.text.trim(),
        status: _selectedStatus,
        chairs: _chairs,
      );

      // Add history entry
      updatedTable.history.add(
        TableHistoryEntry(
          id: TableUtils.generateId('H'),
          timestamp: DateTime.now(),
          type: HistoryEntryType.statusChange,
          description: 'Table details updated',
        ),
      );

      widget.onSave(updatedTable);
      Navigator.of(context).pop();
    }
  }

  List<DiningTable> get _mergedChildren {
    return widget.table.mergedChildren
        .map((childId) => widget.allTables.firstWhere((t) => t.id == childId))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Column(
              children: [
                // Handle
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                // Header
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Text(
                        'Edit Table',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),

                // Form content
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Table name
                          TextFormField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                              labelText: 'Table Name',
                              border: OutlineInputBorder(),
                            ),
                            validator: TableUtils.validateTableName,
                          ),

                          const SizedBox(height: 16),

                          // Status dropdown
                          DropdownButtonFormField<TableStatus>(
                            value: _selectedStatus,
                            decoration: const InputDecoration(
                              labelText: 'Status',
                              border: OutlineInputBorder(),
                            ),
                            items: TableStatus.values.map((status) {
                              return DropdownMenuItem(
                                value: status,
                                child: Row(
                                  children: [
                                    Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: TableUtils.getStatusColor(
                                          status,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(TableUtils.getStatusText(status)),
                                  ],
                                ),
                              );
                            }).toList(),
                            onChanged: (status) {
                              if (status != null) {
                                setState(() {
                                  _selectedStatus = status;
                                });
                              }
                            },
                          ),

                          const SizedBox(height: 16),

                          // Status preview
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: TableUtils.getStatusColor(
                                _selectedStatus,
                              ).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: TableUtils.getStatusColor(
                                  _selectedStatus,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.preview,
                                  color: TableUtils.getStatusColor(
                                    _selectedStatus,
                                  ),
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Status: ${TableUtils.getStatusText(_selectedStatus)}',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: TableUtils.getStatusColor(
                                          _selectedStatus,
                                        ),
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Chairs stepper
                          Row(
                            children: [
                              Text(
                                'Chairs:',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const Spacer(),
                              IconButton(
                                onPressed: _chairs > 1
                                    ? () => setState(() => _chairs--)
                                    : null,
                                icon: const Icon(Icons.remove),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.outline,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '$_chairs',
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ),
                              IconButton(
                                onPressed: _chairs < 12
                                    ? () => setState(() => _chairs++)
                                    : null,
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // Notes
                          TextFormField(
                            controller: _notesController,
                            decoration: const InputDecoration(
                              labelText: 'Notes',
                              border: OutlineInputBorder(),
                              alignLabelWithHint: true,
                            ),
                            maxLines: 3,
                          ),

                          // Merged children section
                          if (widget.table.isMergedParent) ...[
                            const SizedBox(height: 24),
                            Row(
                              children: [
                                Text(
                                  'Merged Members',
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                TextButton.icon(
                                  onPressed: () {
                                    widget.onSplit(widget.table.id);
                                    Navigator.of(context).pop();
                                  },
                                  icon: const Icon(Icons.call_split),
                                  label: const Text('Split'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ..._mergedChildren.map(
                              (child) => Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            child.name,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                          Text(
                                            '${child.chairs} chairs',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: TableUtils.getStatusColor(
                                          child.status,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        TableUtils.getStatusText(child.status),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),

                // Action buttons
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: FilledButton(
                          onPressed: _save,
                          child: const Text('Save'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
