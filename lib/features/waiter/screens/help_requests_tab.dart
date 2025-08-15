import 'package:flutter/material.dart';
import '../models/waiter_models.dart';
import '../models/dummy_data.dart';
import 'table_orders_screen.dart';

class HelpRequestsTab extends StatefulWidget {
  final VoidCallback onHelpRequestUpdate;

  const HelpRequestsTab({super.key, required this.onHelpRequestUpdate});

  @override
  State<HelpRequestsTab> createState() => _HelpRequestsTabState();
}

class _HelpRequestsTabState extends State<HelpRequestsTab> {
  List<HelpRequest> _helpRequests = [];

  @override
  void initState() {
    super.initState();
    _loadHelpRequests();
  }

  void _loadHelpRequests() {
    setState(() {
      _helpRequests = WaiterDummyData.helpRequests;
    });
  }

  void _handleRequest(HelpRequest request) {
    setState(() {
      _helpRequests.remove(request);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Help request for Table ${request.tableId} handled (UI-only)',
        ),
        backgroundColor: Colors.green,
      ),
    );

    // Update parent widget
    widget.onHelpRequestUpdate();
  }

  void _goToTable(int tableId) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => TableOrdersScreen(tableId: tableId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _helpRequests.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 64,
                    color: Colors.green[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No help requests',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'All customers are being assisted',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: () async {
                _loadHelpRequests();
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _helpRequests.length,
                itemBuilder: (context, index) {
                  final request = _helpRequests[index];
                  return _HelpRequestCard(
                    request: request,
                    onGo: () => _goToTable(request.tableId),
                    onHandled: () => _handleRequest(request),
                  );
                },
              ),
            ),
    );
  }
}

class _HelpRequestCard extends StatelessWidget {
  final HelpRequest request;
  final VoidCallback onGo;
  final VoidCallback onHandled;

  const _HelpRequestCard({
    required this.request,
    required this.onGo,
    required this.onHandled,
  });

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else {
      return '${difference.inHours}h ${difference.inMinutes % 60}m ago';
    }
  }

  String _formatTimeDetailed(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final isUrgent =
        DateTime.now().difference(request.requestTime).inMinutes > 10;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isUrgent
            ? const BorderSide(color: Colors.red, width: 1)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isUrgent
                        ? Colors.red.withValues(alpha: 0.1)
                        : Colors.orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    isUrgent ? Icons.priority_high : Icons.help_outline,
                    color: isUrgent ? Colors.red : Colors.orange,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Table ${request.tableId}',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        request.reason,
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                    ],
                  ),
                ),
                if (isUrgent)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'URGENT',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // Time info
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 8),
                  Text(
                    'Requested at ${_formatTimeDetailed(request.requestTime)} (${_formatTime(request.requestTime)})',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onGo,
                    icon: const Icon(Icons.directions_walk, size: 18),
                    label: const Text('Go'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Theme.of(context).primaryColor,
                      side: BorderSide(color: Theme.of(context).primaryColor),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onHandled,
                    icon: const Icon(Icons.check, size: 18),
                    label: const Text('Handled'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.withValues(alpha: 0.1),
                      foregroundColor: Colors.green,
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
