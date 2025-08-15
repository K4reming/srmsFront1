import 'package:flutter/material.dart';

class Employee {
  final String id;
  final String name;
  String role;
  final bool isOnline;
  final String avatar;
  final DateTime? lastSeen;
  final String phoneNumber;
  final String email;
  final DateTime hireDate;
  final String department;
  final double hourlyRate;

  Employee({
    required this.id,
    required this.name,
    required this.role,
    required this.isOnline,
    required this.avatar,
    this.lastSeen,
    required this.phoneNumber,
    required this.email,
    required this.hireDate,
    required this.department,
    required this.hourlyRate,
  });
}

class GMEmployeesModal extends StatefulWidget {
  const GMEmployeesModal({super.key});

  @override
  State<GMEmployeesModal> createState() => _GMEmployeesModalState();
}

class _GMEmployeesModalState extends State<GMEmployeesModal> {
  String selectedFilter = 'all';
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<String> availableRoles = [
    'Chef',
    'Waiter',
    'Cashier',
    'Kitchen Staff',
    'Manager',
    'Hostess',
    'Cook',
    'Cleaner',
    'Security',
    'Supervisor',
    'Assistant Manager',
    'Bartender',
  ];

  final List<Employee> employees = [
    Employee(
      id: 'EMP001',
      name: 'Ahmed Ali',
      role: 'Chef',
      isOnline: true,
      avatar: 'A',
      phoneNumber: '+20123456789',
      email: 'ahmed.ali@restaurant.com',
      hireDate: DateTime(2023, 1, 15),
      department: 'Kitchen',
      hourlyRate: 25.0,
    ),
    Employee(
      id: 'EMP002',
      name: 'Sara Mohamed',
      role: 'Waiter',
      isOnline: true,
      avatar: 'S',
      phoneNumber: '+20123456790',
      email: 'sara.mohamed@restaurant.com',
      hireDate: DateTime(2023, 3, 10),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    Employee(
      id: 'EMP003',
      name: 'Omar Hassan',
      role: 'Cashier',
      isOnline: true,
      avatar: 'O',
      phoneNumber: '+20123456791',
      email: 'omar.hassan@restaurant.com',
      hireDate: DateTime(2023, 2, 20),
      department: 'Front Office',
      hourlyRate: 20.0,
    ),
    Employee(
      id: 'EMP004',
      name: 'Fatima Nour',
      role: 'Waiter',
      isOnline: true,
      avatar: 'F',
      phoneNumber: '+20123456792',
      email: 'fatima.nour@restaurant.com',
      hireDate: DateTime(2023, 4, 5),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    Employee(
      id: 'EMP005',
      name: 'Youssef Ibrahim',
      role: 'Kitchen Staff',
      isOnline: true,
      avatar: 'Y',
      phoneNumber: '+20123456793',
      email: 'youssef.ibrahim@restaurant.com',
      hireDate: DateTime(2023, 1, 25),
      department: 'Kitchen',
      hourlyRate: 16.0,
    ),
    Employee(
      id: 'EMP006',
      name: 'Nadia Adel',
      role: 'Manager',
      isOnline: true,
      avatar: 'N',
      phoneNumber: '+20123456794',
      email: 'nadia.adel@restaurant.com',
      hireDate: DateTime(2022, 11, 10),
      department: 'Management',
      hourlyRate: 35.0,
    ),
    Employee(
      id: 'EMP007',
      name: 'Karim Mostafa',
      role: 'Waiter',
      isOnline: true,
      avatar: 'K',
      phoneNumber: '+20123456795',
      email: 'karim.mostafa@restaurant.com',
      hireDate: DateTime(2023, 5, 15),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    Employee(
      id: 'EMP008',
      name: 'Layla Farouk',
      role: 'Hostess',
      isOnline: true,
      avatar: 'L',
      phoneNumber: '+20123456796',
      email: 'layla.farouk@restaurant.com',
      hireDate: DateTime(2023, 3, 25),
      department: 'Service',
      hourlyRate: 17.0,
    ),
    Employee(
      id: 'EMP009',
      name: 'Hassan Zayed',
      role: 'Cook',
      isOnline: true,
      avatar: 'H',
      phoneNumber: '+20123456797',
      email: 'hassan.zayed@restaurant.com',
      hireDate: DateTime(2023, 2, 8),
      department: 'Kitchen',
      hourlyRate: 22.0,
    ),
    Employee(
      id: 'EMP010',
      name: 'Amira Salah',
      role: 'Waiter',
      isOnline: true,
      avatar: 'AM',
      phoneNumber: '+20123456798',
      email: 'amira.salah@restaurant.com',
      hireDate: DateTime(2023, 4, 20),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    Employee(
      id: 'EMP011',
      name: 'Tarek Gamal',
      role: 'Cleaner',
      isOnline: true,
      avatar: 'T',
      phoneNumber: '+20123456799',
      email: 'tarek.gamal@restaurant.com',
      hireDate: DateTime(2023, 1, 30),
      department: 'Maintenance',
      hourlyRate: 14.0,
    ),
    Employee(
      id: 'EMP012',
      name: 'Aya Mahmoud',
      role: 'Cashier',
      isOnline: true,
      avatar: 'AY',
      phoneNumber: '+20123456800',
      email: 'aya.mahmoud@restaurant.com',
      hireDate: DateTime(2023, 3, 15),
      department: 'Front Office',
      hourlyRate: 20.0,
    ),
    Employee(
      id: 'EMP013',
      name: 'Mohamed Elsayed',
      role: 'Kitchen Staff',
      isOnline: true,
      avatar: 'M',
      phoneNumber: '+20123456801',
      email: 'mohamed.elsayed@restaurant.com',
      hireDate: DateTime(2023, 2, 28),
      department: 'Kitchen',
      hourlyRate: 16.0,
    ),
    Employee(
      id: 'EMP014',
      name: 'Heba Tamer',
      role: 'Waiter',
      isOnline: true,
      avatar: 'HE',
      phoneNumber: '+20123456802',
      email: 'heba.tamer@restaurant.com',
      hireDate: DateTime(2023, 4, 12),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    Employee(
      id: 'EMP015',
      name: 'Mustafa Wael',
      role: 'Security',
      isOnline: true,
      avatar: 'MU',
      phoneNumber: '+20123456803',
      email: 'mustafa.wael@restaurant.com',
      hireDate: DateTime(2023, 1, 5),
      department: 'Security',
      hourlyRate: 15.0,
    ),
    // Offline employees
    Employee(
      id: 'EMP016',
      name: 'Noha Fathy',
      role: 'Waiter',
      isOnline: false,
      avatar: 'NO',
      lastSeen: DateTime.now().subtract(const Duration(hours: 2)),
      phoneNumber: '+20123456804',
      email: 'noha.fathy@restaurant.com',
      hireDate: DateTime(2023, 3, 5),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    Employee(
      id: 'EMP017',
      name: 'Rami Ashraf',
      role: 'Cook',
      isOnline: false,
      avatar: 'R',
      lastSeen: DateTime.now().subtract(const Duration(hours: 4)),
      phoneNumber: '+20123456805',
      email: 'rami.ashraf@restaurant.com',
      hireDate: DateTime(2023, 2, 15),
      department: 'Kitchen',
      hourlyRate: 22.0,
    ),
    Employee(
      id: 'EMP018',
      name: 'Dina Emad',
      role: 'Hostess',
      isOnline: false,
      avatar: 'D',
      lastSeen: DateTime.now().subtract(const Duration(hours: 6)),
      phoneNumber: '+20123456806',
      email: 'dina.emad@restaurant.com',
      hireDate: DateTime(2023, 4, 8),
      department: 'Service',
      hourlyRate: 17.0,
    ),
    Employee(
      id: 'EMP019',
      name: 'Sherif Khaled',
      role: 'Kitchen Staff',
      isOnline: false,
      avatar: 'SH',
      lastSeen: DateTime.now().subtract(const Duration(hours: 8)),
      phoneNumber: '+20123456807',
      email: 'sherif.khaled@restaurant.com',
      hireDate: DateTime(2023, 1, 20),
      department: 'Kitchen',
      hourlyRate: 16.0,
    ),
    Employee(
      id: 'EMP020',
      name: 'Rana Yasser',
      role: 'Waiter',
      isOnline: false,
      avatar: 'RA',
      lastSeen: DateTime.now().subtract(const Duration(hours: 12)),
      phoneNumber: '+20123456808',
      email: 'rana.yasser@restaurant.com',
      hireDate: DateTime(2023, 3, 18),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    // Add more offline employees with complete data...
    Employee(
      id: 'EMP021',
      name: 'Adel Samy',
      role: 'Cleaner',
      isOnline: false,
      avatar: 'AD',
      lastSeen: DateTime.now().subtract(const Duration(hours: 16)),
      phoneNumber: '+20123456809',
      email: 'adel.samy@restaurant.com',
      hireDate: DateTime(2023, 2, 10),
      department: 'Maintenance',
      hourlyRate: 14.0,
    ),
    Employee(
      id: 'EMP022',
      name: 'Rana Yasser',
      role: 'Waiter',
      isOnline: false,
      avatar: 'RA',
      lastSeen: DateTime.now().subtract(const Duration(hours: 12)),
      phoneNumber: '+20123456810',
      email: 'rana.yasser@restaurant.com',
      hireDate: DateTime(2023, 4, 5),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    Employee(
      id: 'EMP023',
      name: 'Mariam Hany',
      role: 'Cashier',
      isOnline: false,
      avatar: 'MA',
      lastSeen: DateTime.now().subtract(const Duration(days: 1)),
      phoneNumber: '+20123456811',
      email: 'mariam.hany@restaurant.com',
      hireDate: DateTime(2023, 5, 20),
      department: 'Front Office',
      hourlyRate: 16.0,
    ),
    Employee(
      id: 'EMP024',
      name: 'Bassam Nabil',
      role: 'Security',
      isOnline: false,
      avatar: 'B',
      lastSeen: DateTime.now().subtract(const Duration(days: 1)),
      phoneNumber: '+20123456812',
      email: 'bassam.nabil@restaurant.com',
      hireDate: DateTime(2023, 3, 8),
      department: 'Security',
      hourlyRate: 20.0,
    ),
    Employee(
      id: 'EMP025',
      name: 'Salma Reda',
      role: 'Manager',
      isOnline: false,
      avatar: 'SA',
      lastSeen: DateTime.now().subtract(const Duration(days: 2)),
      phoneNumber: '+20123456813',
      email: 'salma.reda@restaurant.com',
      hireDate: DateTime(2022, 10, 12),
      department: 'Management',
      hourlyRate: 35.0,
    ),
    Employee(
      id: 'EMP026',
      name: 'Eslam Fouad',
      role: 'Cook',
      isOnline: false,
      avatar: 'E',
      lastSeen: DateTime.now().subtract(const Duration(days: 2)),
      phoneNumber: '+20123456814',
      email: 'eslam.fouad@restaurant.com',
      hireDate: DateTime(2023, 6, 3),
      department: 'Kitchen',
      hourlyRate: 22.0,
    ),
    Employee(
      id: 'EMP027',
      name: 'Ghada Magdy',
      role: 'Waiter',
      isOnline: false,
      avatar: 'G',
      lastSeen: DateTime.now().subtract(const Duration(days: 3)),
      phoneNumber: '+20123456815',
      email: 'ghada.magdy@restaurant.com',
      hireDate: DateTime(2023, 4, 18),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    Employee(
      id: 'EMP028',
      name: 'Waleed Samir',
      role: 'Kitchen Staff',
      isOnline: false,
      avatar: 'W',
      lastSeen: DateTime.now().subtract(const Duration(days: 3)),
      phoneNumber: '+20123456816',
      email: 'waleed.samir@restaurant.com',
      hireDate: DateTime(2023, 7, 9),
      department: 'Kitchen',
      hourlyRate: 17.0,
    ),
    Employee(
      id: 'EMP029',
      name: 'Yasmin Osama',
      role: 'Hostess',
      isOnline: false,
      avatar: 'YA',
      lastSeen: DateTime.now().subtract(const Duration(days: 4)),
      phoneNumber: '+20123456817',
      email: 'yasmin.osama@restaurant.com',
      hireDate: DateTime(2023, 2, 25),
      department: 'Front Office',
      hourlyRate: 16.0,
    ),
    Employee(
      id: 'EMP030',
      name: 'Hazem Medhat',
      role: 'Waiter',
      isOnline: false,
      avatar: 'HA',
      lastSeen: DateTime.now().subtract(const Duration(days: 5)),
      phoneNumber: '+20123456818',
      email: 'hazem.medhat@restaurant.com',
      hireDate: DateTime(2023, 8, 14),
      department: 'Service',
      hourlyRate: 18.0,
    ),
    Employee(
      id: 'EMP031',
      name: 'Doaa Hesham',
      role: 'Cleaner',
      isOnline: false,
      avatar: 'DO',
      lastSeen: DateTime.now().subtract(const Duration(days: 7)),
      phoneNumber: '+20123456819',
      email: 'doaa.hesham@restaurant.com',
      hireDate: DateTime(2023, 1, 30),
      department: 'Maintenance',
      hourlyRate: 13.0,
    ),
  ];

  List<Employee> get filteredEmployees {
    List<Employee> filtered;

    switch (selectedFilter) {
      case 'online':
        filtered = employees.where((e) => e.isOnline).toList();
        break;
      case 'offline':
        filtered = employees.where((e) => !e.isOnline).toList();
        break;
      default:
        filtered = employees;
    }

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (employee) =>
                employee.name.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                employee.role.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                employee.department.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    return filtered;
  }

  int get onlineCount => employees.where((e) => e.isOnline).length;
  int get offlineCount => employees.where((e) => !e.isOnline).length;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12),
            decoration: BoxDecoration(
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Team Status',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Stats row
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        colorScheme.primaryContainer,
                        colorScheme.primaryContainer.withValues(alpha: 0.7),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildStatItem(
                          'Online',
                          onlineCount.toString(),
                          Colors.green,
                          Icons.circle,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: colorScheme.onPrimaryContainer.withValues(
                          alpha: 0.2,
                        ),
                      ),
                      Expanded(
                        child: _buildStatItem(
                          'Offline',
                          offlineCount.toString(),
                          Colors.grey,
                          Icons.circle,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: colorScheme.onPrimaryContainer.withValues(
                          alpha: 0.2,
                        ),
                      ),
                      Expanded(
                        child: _buildStatItem(
                          'Total',
                          employees.length.toString(),
                          colorScheme.primary,
                          Icons.people,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Filter chips
                Row(
                  children: [
                    _buildFilterChip('all', 'All (${employees.length})'),
                    const SizedBox(width: 8),
                    _buildFilterChip('online', 'Online ($onlineCount)'),
                    const SizedBox(width: 8),
                    _buildFilterChip('offline', 'Offline ($offlineCount)'),
                  ],
                ),

                const SizedBox(height: 16),

                // Search field
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration: InputDecoration(
                    hintText:
                        'Search employees by name, role, or department...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => searchQuery = '');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: colorScheme.surfaceContainer,
                  ),
                ),
              ],
            ),
          ),

          // Employee list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: filteredEmployees.length,
              itemBuilder: (context, index) {
                final employee = filteredEmployees[index];
                return _buildEmployeeCard(employee, colorScheme);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onPrimaryContainer.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String value, String label) {
    final isSelected = selectedFilter == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() {
            selectedFilter = value;
          });
        }
      },
      selectedColor: Theme.of(
        context,
      ).colorScheme.primary.withValues(alpha: 0.2),
      checkmarkColor: Theme.of(context).colorScheme.primary,
      labelStyle: TextStyle(
        color: isSelected ? Theme.of(context).colorScheme.primary : null,
        fontWeight: isSelected ? FontWeight.bold : null,
        fontSize: 12,
      ),
    );
  }

  Widget _buildEmployeeCard(Employee employee, ColorScheme colorScheme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _showEmployeeDetailsDialog(employee),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: employee.isOnline
                    ? Colors.green.withValues(alpha: 0.3)
                    : colorScheme.outline.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Avatar
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: employee.isOnline
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                      child: Text(
                        employee.avatar,
                        style: TextStyle(
                          color: employee.isOnline
                              ? colorScheme.onPrimary
                              : colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: employee.isOnline ? Colors.green : Colors.grey,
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

                const SizedBox(width: 16),

                // Employee info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        employee.name,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: employee.isOnline
                                  ? null
                                  : colorScheme.onSurfaceVariant.withValues(
                                      alpha: 0.7,
                                    ),
                            ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: _getRoleColor(
                                employee.role,
                              ).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              employee.role,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: _getRoleColor(employee.role),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            employee.department,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: colorScheme.onSurfaceVariant
                                      .withValues(alpha: 0.7),
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Actions and Status
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Edit role button
                        IconButton(
                          icon: Icon(
                            Icons.edit,
                            size: 18,
                            color: colorScheme.primary,
                          ),
                          onPressed: () => _showRoleEditDialog(employee),
                          tooltip: 'Edit Role',
                        ),
                        const SizedBox(width: 4),
                        // Status indicator
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: employee.isOnline
                                ? Colors.green.withValues(alpha: 0.1)
                                : Colors.grey.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            employee.isOnline ? 'Online' : 'Offline',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: employee.isOnline
                                      ? Colors.green
                                      : Colors.grey,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ],
                    ),
                    if (!employee.isOnline && employee.lastSeen != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        _formatLastSeen(employee.lastSeen!),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getRoleColor(String role) {
    switch (role.toLowerCase()) {
      case 'chef':
      case 'cook':
        return Colors.red;
      case 'waiter':
        return Colors.blue;
      case 'manager':
        return Colors.purple;
      case 'cashier':
        return Colors.green;
      case 'kitchen staff':
        return Colors.orange;
      case 'hostess':
        return Colors.pink;
      case 'cleaner':
        return Colors.teal;
      case 'security':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }

  String _formatLastSeen(DateTime lastSeen) {
    final now = DateTime.now();
    final difference = now.difference(lastSeen);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  void _showEmployeeDetailsDialog(Employee employee) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(24),
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Text(
                      employee.avatar,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          employee.name,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getRoleColor(
                              employee.role,
                            ).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            employee.role,
                            style: TextStyle(
                              color: _getRoleColor(employee.role),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Employee Details
              _buildDetailRow('Employee ID', employee.id, Icons.badge),
              _buildDetailRow(
                'Department',
                employee.department,
                Icons.business,
              ),
              _buildDetailRow('Phone', employee.phoneNumber, Icons.phone),
              _buildDetailRow('Email', employee.email, Icons.email),
              _buildDetailRow(
                'Hire Date',
                '${employee.hireDate.day}/${employee.hireDate.month}/${employee.hireDate.year}',
                Icons.calendar_today,
              ),
              _buildDetailRow(
                'Hourly Rate',
                '\$${employee.hourlyRate.toStringAsFixed(2)}/hr',
                Icons.attach_money,
              ),

              const SizedBox(height: 24),

              // Status
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: employee.isOnline
                      ? Colors.green.withValues(alpha: 0.1)
                      : Colors.grey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      employee.isOnline
                          ? Icons.online_prediction
                          : Icons.offline_pin,
                      color: employee.isOnline ? Colors.green : Colors.grey,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            employee.isOnline
                                ? 'Currently Online'
                                : 'Currently Offline',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: employee.isOnline
                                  ? Colors.green
                                  : Colors.grey,
                            ),
                          ),
                          if (!employee.isOnline && employee.lastSeen != null)
                            Text(
                              'Last seen: ${_formatLastSeen(employee.lastSeen!)}',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: Colors.grey[600]),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _showRoleEditDialog(employee);
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit Role'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                      label: const Text('Close'),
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

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Text(
            '$label:',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(value, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }

  void _showRoleEditDialog(Employee employee) {
    String selectedRole = employee.role;

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.edit, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 8),
            Text('Edit Employee Role'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Employee: ${employee.name}',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Current Role: ${employee.role}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: _getRoleColor(employee.role),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Select New Role:',
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            StatefulBuilder(
              builder: (context, setState) => DropdownButtonFormField<String>(
                value: selectedRole,
                onChanged: (value) => setState(() => selectedRole = value!),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                items: availableRoles
                    .map(
                      (role) => DropdownMenuItem(
                        value: role,
                        child: Row(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: _getRoleColor(role),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(role),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              _updateEmployeeRole(employee, selectedRole);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${employee.name}\'s role updated to $selectedRole',
                  ),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Update Role'),
          ),
        ],
      ),
    );
  }

  void _updateEmployeeRole(Employee employee, String newRole) {
    setState(() {
      employee.role = newRole;
    });

    // Here you would typically call an API to update the employee role
    // For now, we're just updating the local state
    print('Updated ${employee.name} role to $newRole');
  }
}
