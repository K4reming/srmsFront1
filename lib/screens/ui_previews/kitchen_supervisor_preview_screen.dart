import 'package:flutter/material.dart';

class KitchenSupervisorPreviewScreen extends StatefulWidget {
  const KitchenSupervisorPreviewScreen({super.key});

  @override
  State<KitchenSupervisorPreviewScreen> createState() =>
      _KitchenSupervisorPreviewScreenState();
}

class _KitchenSupervisorPreviewScreenState
    extends State<KitchenSupervisorPreviewScreen> {
  String _selectedSection = 'All';

  final List<String> _sections = [
    'All',
    'Hot Station',
    'Cold Station',
    'Grill',
    'Pastry',
  ];

  final List<_TicketItem> _tickets = [
    _TicketItem(
      'T001',
      'Table 12',
      'Hot Station',
      'Grilled Salmon, Pasta',
      'In Progress',
      Colors.orange,
    ),
    _TicketItem(
      'T002',
      'Table 8',
      'Cold Station',
      'Caesar Salad, Mezze',
      'Ready',
      Colors.green,
    ),
    _TicketItem(
      'T003',
      'Table 15',
      'Grill',
      'Beef Tenderloin, Vegetables',
      'Waiting',
      Colors.red,
    ),
    _TicketItem(
      'T004',
      'Table 3',
      'Pastry',
      'Chocolate Cake, Tiramisu',
      'In Progress',
      Colors.orange,
    ),
    _TicketItem(
      'T005',
      'Table 20',
      'Hot Station',
      'Chicken Breast, Rice',
      'Ready',
      Colors.green,
    ),
    _TicketItem(
      'T006',
      'Table 7',
      'Cold Station',
      'Fresh Fruit, Smoothie',
      'In Progress',
      Colors.orange,
    ),
  ];

  final List<_CookStatus> _cooks = [
    _CookStatus('Ahmed Ali', 'Hot Station', 'Available', Colors.green),
    _CookStatus('Sarah Hassan', 'Cold Station', 'Busy', Colors.orange),
    _CookStatus('Omar Farid', 'Grill', 'Break', Colors.yellow),
    _CookStatus('Layla Nour', 'Pastry', 'Available', Colors.green),
    _CookStatus('Khalid Zaid', 'Hot Station', 'Critical', Colors.red),
    _CookStatus('Mona Salam', 'Cold Station', 'Available', Colors.green),
  ];

  List<_TicketItem> get _filteredTickets {
    if (_selectedSection == 'All') return _tickets;
    return _tickets
        .where((ticket) => ticket.section == _selectedSection)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kitchen Supervisor — UI Preview'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
      ),
      body: Row(
        children: [
          // Tickets area (70%)
          Expanded(
            flex: 7,
            child: Column(
              children: [
                // Header with filters
                Container(
                  padding: const EdgeInsets.all(16),
                  color: colorScheme.surfaceContainerLow,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kitchen Tickets',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Section filters
                      SizedBox(
                        height: 40,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _sections.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final section = _sections[index];
                            final isSelected = section == _selectedSection;

                            return FilterChip(
                              label: Text(section),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() => _selectedSection = section);
                              },
                              selectedColor: colorScheme.primaryContainer,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // Tickets horizontal scroll
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.all(16),
                    child: Row(children: _buildTicketLanes()),
                  ),
                ),
              ],
            ),
          ),

          // Cooks roster (30%)
          Container(
            width: MediaQuery.of(context).size.width * 0.3,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              border: Border(
                left: BorderSide(
                  color: colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
            ),
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    border: Border(
                      bottom: BorderSide(
                        color: colorScheme.outline.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.people, color: colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Cooks Roster',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // Cooks list
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: _cooks.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final cook = _cooks[index];
                      return _buildCookCard(cook);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildTicketLanes() {
    final statusGroups = {
      'Waiting': Colors.red,
      'In Progress': Colors.orange,
      'Ready': Colors.green,
    };

    return statusGroups.entries.map((entry) {
      final status = entry.key;
      final color = entry.value;
      final tickets = _filteredTickets
          .where((t) => t.status == status)
          .toList();

      return Container(
        width: 280,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Lane header
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
                border: Border.all(color: color.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.circle, color: color, size: 12),
                  const SizedBox(width: 8),
                  Text(
                    '$status (${tickets.length})',
                    style: TextStyle(fontWeight: FontWeight.bold, color: color),
                  ),
                ],
              ),
            ),

            // Tickets
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(8),
                  ),
                  border: Border.all(color: color.withValues(alpha: 0.3)),
                ),
                child: tickets.isEmpty
                    ? Center(
                        child: Text(
                          'No tickets',
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(8),
                        itemCount: tickets.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          return _buildTicketCard(tickets[index]);
                        },
                      ),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildTicketCard(_TicketItem ticket) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  ticket.id,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: ticket.statusColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    ticket.section,
                    style: TextStyle(
                      fontSize: 10,
                      color: ticket.statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              ticket.table,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              ticket.items,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCookCard(_CookStatus cook) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Status indicator
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: cook.statusColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),

            // Cook info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cook.name,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    cook.section,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            // Status badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: cook.statusColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                cook.status,
                style: TextStyle(
                  fontSize: 10,
                  color: cook.statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TicketItem {
  final String id;
  final String table;
  final String section;
  final String items;
  final String status;
  final Color statusColor;

  const _TicketItem(
    this.id,
    this.table,
    this.section,
    this.items,
    this.status,
    this.statusColor,
  );
}

class _CookStatus {
  final String name;
  final String section;
  final String status;
  final Color statusColor;

  const _CookStatus(this.name, this.section, this.status, this.statusColor);
}
