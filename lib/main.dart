import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/employees_dashboard_screen.dart';
import 'features/warehouse/screens/warehouse_home_screen.dart';

void main() {
  runApp(const DiningHallApp());
}

class DiningHallApp extends StatelessWidget {
  const DiningHallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant Management System',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const EmployeesDashboardScreen(),
    const WarehouseHomeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.people), label: 'Employees'),
          NavigationDestination(
            icon: Icon(Icons.warehouse),
            label: 'Warehouse',
          ),
        ],
      ),
    );
  }
}
