import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import '../features/waiter/screens/waiter_home_screen.dart';
import '../features/warehouse/screens/warehouse_home_screen.dart';
import '../features/menu/screens/menu_home_screen.dart';
import '../features/head_chef/screens/head_chef_home_screen.dart';
import '../features/cooks_board/screens/cooks_board_screen.dart';
import '../features/controller/screens/controller_home_screen.dart';
import '../features/general_manager/screens/general_manager_dashboard.dart';
import '../widgets/operational_summary/operational_summary.dart';
import '../services/auth_service.dart';
import '../models/user_role.dart';
import 'login_screen.dart';

class EmployeesDashboardScreen extends StatelessWidget {
  const EmployeesDashboardScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await AuthService.instance.logout();
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Check if user is logged in
    if (!AuthService.instance.isLoggedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute<void>(builder: (context) => const LoginScreen()),
        );
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final allowedCards = AuthService.instance.getAllowedRoleCards();
    final userName = AuthService.instance.currentUserName ?? 'User';
    final userRole =
        AuthService.instance.currentUserRole?.displayName ?? 'Employee';

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Employee Dashboard'),
            Text(
              '$userName - $userRole',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: false,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle),
            onSelected: (value) {
              if (value == 'logout') {
                _logout(context);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    const Icon(Icons.person),
                    const SizedBox(width: 8),
                    Text(userName),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: const Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Logout', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Department tiles section
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: _getCrossAxisCount(context),
                childAspectRatio: _getChildAspectRatio(context),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: _buildAllowedRoleCards(context, allowedCards),
              ),
            ),
            // Show operational summary for all employees
            const OperationalSummaryStrip(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildAllowedRoleCards(
    BuildContext context,
    List<String> allowedCards,
  ) {
    final List<Widget> cards = [];

    if (allowedCards.contains('dining_hall_manager')) {
      cards.add(
        _buildRoleCard(
          context,
          roleId: 'dining_hall_manager',
          title: 'Dining Hall Manager',
          icon: Icons.restaurant,
          color: const Color(0xFF6366F1),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const DashboardScreen(),
            ),
          ),
        ),
      );
    }

    if (allowedCards.contains('warehouse_management')) {
      cards.add(
        _buildRoleCard(
          context,
          roleId: 'warehouse_management',
          title: 'Warehouse Management',
          icon: Icons.warehouse,
          color: const Color(0xFFF59E0B),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const WarehouseHomeScreen(),
            ),
          ),
        ),
      );
    }

    if (allowedCards.contains('waiter')) {
      cards.add(
        _buildRoleCard(
          context,
          roleId: 'waiter',
          title: 'Waiter',
          icon: Icons.room_service,
          color: const Color(0xFF3B82F6),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const WaiterHomeScreen(),
            ),
          ),
        ),
      );
    }

    if (allowedCards.contains('menu')) {
      cards.add(
        _buildRoleCard(
          context,
          roleId: 'menu',
          title: 'Menu',
          icon: Icons.restaurant_menu,
          color: const Color(0xFF10B981),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const EmployeeMenuHomeScreen(),
            ),
          ),
        ),
      );
    }

    if (allowedCards.contains('kitchen_section_supervisor')) {
      cards.add(
        _buildRoleCard(
          context,
          roleId: 'kitchen_section_supervisor',
          title: 'Kitchen Section Supervisor',
          icon: Icons.assignment_ind,
          color: const Color(0xFFEF4444),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const CooksBoardScreen(),
            ),
          ),
        ),
      );
    }

    if (allowedCards.contains('head_chef')) {
      cards.add(
        _buildRoleCard(
          context,
          roleId: 'head_chef',
          title: 'Head Chef',
          icon: Icons.lunch_dining,
          color: const Color(0xFFDC2626),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const HeadChefHomeScreen(),
            ),
          ),
        ),
      );
    }

    if (allowedCards.contains('controller')) {
      cards.add(
        _buildRoleCard(
          context,
          roleId: 'controller',
          title: 'Controller',
          icon: Icons.dashboard,
          color: const Color(0xFF8B5CF6),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const ControllerHomeScreen(),
            ),
          ),
        ),
      );
    }

    if (allowedCards.contains('cooks_tasks_board')) {
      cards.add(
        _buildRoleCard(
          context,
          roleId: 'cooks_tasks_board',
          title: 'Cooks Tasks Board',
          icon: Icons.kitchen,
          color: const Color(0xFF06B6D4),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const CooksBoardScreen(),
            ),
          ),
        ),
      );
    }

    if (allowedCards.contains('general_manager')) {
      cards.add(
        _buildRoleCard(
          context,
          roleId: 'general_manager',
          title: 'General Manager',
          icon: Icons.analytics,
          color: const Color(0xFF7C3AED),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const GeneralManagerDashboard(),
            ),
          ),
        ),
      );
    }

    return cards;
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) {
      return 2; // XS: 2 columns
    } else if (width < 840) {
      return 3; // SM: 3 columns
    } else if (width < 1200) {
      return 4; // MD: 4 columns
    } else {
      return 5; // LG: 5 columns
    }
  }

  double _getChildAspectRatio(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) {
      return 0.9; // XS: taller cards
    } else if (width < 840) {
      return 1.0; // SM: square-ish
    } else {
      return 1.1; // MD+: wider cards
    }
  }

  double _getIconPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 12;
    if (width < 840) return 14;
    return 16;
  }

  double _getIconSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 32;
    if (width < 840) return 36;
    return 40;
  }

  double _getSpacing(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 8;
    if (width < 840) return 12;
    return 16;
  }

  double _getFontSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 12;
    if (width < 840) return 14;
    return 16;
  }

  Widget _buildRoleCard(
    BuildContext context, {
    required String roleId,
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withValues(alpha: 0.1),
                color.withValues(alpha: 0.05),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(_getIconPadding(context)),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: _getIconSize(context), color: color),
              ),
              SizedBox(height: _getSpacing(context)),
              Flexible(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                    fontSize: _getFontSize(context),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 8),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: color.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
