import 'package:flutter/material.dart';
import '../models/warehouse_models.dart';
import '../sheets/request_detail_sheet.dart';

class KitchenRequestsTab extends StatefulWidget {
  const KitchenRequestsTab({super.key});

  @override
  State<KitchenRequestsTab> createState() => _KitchenRequestsTabState();
}

class _KitchenRequestsTabState extends State<KitchenRequestsTab> {
  String _searchQuery = '';
  RequestStatus? _selectedStatus;
  bool _sortByUrgent = false;

  final List<KitchenRequest> _allRequests = DummyData.kitchenRequests;

  List<KitchenRequest> get _filteredRequests {
    var requests = List<KitchenRequest>.from(_allRequests);

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      requests = requests
          .where(
            (request) =>
                request.requestedBy.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                request.notes.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                request.items.any(
                  (item) => item.itemName.toLowerCase().contains(
                    _searchQuery.toLowerCase(),
                  ),
                ),
          )
          .toList();
    }

    // Filter by status
    if (_selectedStatus != null) {
      requests = requests
          .where((request) => request.status == _selectedStatus)
          .toList();
    }

    // Sort by urgent requests first if enabled
    if (_sortByUrgent) {
      requests.sort((a, b) {
        if (a.isUrgent && !b.isUrgent) return -1;
        if (!a.isUrgent && b.isUrgent) return 1;
        return b.requestDate.compareTo(a.requestDate);
      });
    } else {
      // Default sort by date (newest first)
      requests.sort((a, b) => b.requestDate.compareTo(a.requestDate));
    }

    return requests;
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
                  hintText: 'Search requests...',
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
                    // Status filter
                    FilterChip(
                      label: Text(_selectedStatus?.name ?? 'All Status'),
                      selected: _selectedStatus != null,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _showStatusFilter();
                          } else {
                            _selectedStatus = null;
                          }
                        });
                      },
                    ),
                    const SizedBox(width: 8),

                    // Urgent first toggle
                    FilterChip(
                      label: const Text('Urgent First'),
                      selected: _sortByUrgent,
                      onSelected: (selected) {
                        setState(() => _sortByUrgent = selected);
                      },
                    ),
                    const SizedBox(width: 8),

                    // Clear filters
                    if (_selectedStatus != null || _sortByUrgent)
                      ActionChip(
                        label: const Text('Clear'),
                        onPressed: () {
                          setState(() {
                            _selectedStatus = null;
                            _sortByUrgent = false;
                          });
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Results header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: colorScheme.surfaceContainerLow,
          child: Row(
            children: [
              Text(
                '${_filteredRequests.length} request${_filteredRequests.length != 1 ? 's' : ''}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => _refreshRequests(),
                icon: const Icon(Icons.refresh, size: 20),
                tooltip: 'Refresh',
              ),
            ],
          ),
        ),

        // Requests list
        Expanded(
          child: _filteredRequests.isEmpty
              ? _buildEmptyState()
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredRequests.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final request = _filteredRequests[index];
                    return _RequestCard(
                      request: request,
                      onTap: () => _showRequestDetail(request),
                      onStatusChanged: (status) =>
                          _updateRequestStatus(request, status),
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
            Icons.restaurant_menu,
            size: 64,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 16),
          Text(
            'No requests found',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _searchQuery.isNotEmpty || _selectedStatus != null
                ? 'Try adjusting your filters'
                : 'Kitchen requests will appear here',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  void _showStatusFilter() {
    showModalBottomSheet<RequestStatus>(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter by Status',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            ...RequestStatus.values.map(
              (status) => ListTile(
                title: Text(status.displayName),
                leading: Icon(status.icon, color: status.color),
                onTap: () {
                  setState(() => _selectedStatus = status);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showRequestDetail(KitchenRequest request) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => RequestDetailSheet(request: request),
    );
  }

  void _updateRequestStatus(KitchenRequest request, RequestStatus newStatus) {
    setState(() {
      // In a real app, this would update the backend
      final index = _allRequests.indexWhere((r) => r.id == request.id);
      if (index != -1) {
        _allRequests[index] = request.copyWith(status: newStatus);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Request status updated to ${newStatus.displayName} (UI only)',
        ),
      ),
    );
  }

  void _refreshRequests() {
    // In a real app, this would fetch fresh data
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Requests refreshed (UI only)'),
        duration: Duration(seconds: 1),
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  final KitchenRequest request;
  final VoidCallback onTap;
  final void Function(RequestStatus) onStatusChanged;

  const _RequestCard({
    required this.request,
    required this.onTap,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colorScheme.outline.withValues(alpha: 0.2)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  if (request.isUrgent)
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
                        'URGENT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  if (request.isUrgent) const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Request #${request.id}',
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
                      color: request.status.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: request.status.color.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          request.status.icon,
                          size: 14,
                          color: request.status.color,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          request.status.displayName,
                          style: TextStyle(
                            color: request.status.color,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Requested by & date
              Row(
                children: [
                  Icon(
                    Icons.person,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    request.requestedBy,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.schedule,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDate(request.requestDate),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Items summary
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${request.items.length} item${request.items.length != 1 ? 's' : ''} requested:',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ...request.items
                        .take(3)
                        .map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              '• ${item.itemName} (${item.quantity} ${item.unit})',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ),
                    if (request.items.length > 3)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          '• +${request.items.length - 3} more items',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Notes (if any)
              if (request.notes.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.tertiaryContainer.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.note,
                            size: 16,
                            color: colorScheme.tertiary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Notes:',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.tertiary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        request.notes,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onTertiaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // Quick actions
              if (request.status == RequestStatus.pending) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            onStatusChanged(RequestStatus.inProgress),
                        icon: const Icon(Icons.play_arrow, size: 16),
                        label: const Text('Start'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () =>
                            onStatusChanged(RequestStatus.completed),
                        icon: const Icon(Icons.check, size: 16),
                        label: const Text('Complete'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        return '${difference.inMinutes}m ago';
      }
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
