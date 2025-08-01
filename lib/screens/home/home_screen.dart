import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'package:smart_expense_tracker/screens/add_expense/expenses_tab.dart';
import 'package:smart_expense_tracker/screens/budget/budget_tab.dart';
import 'package:smart_expense_tracker/screens/reports/reports_tab.dart';
import 'package:smart_expense_tracker/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool isDarkMode = false;

  final List<Widget> _screens = [
    // HomeTab will be replaced with a custom widget below
    Container(), // Placeholder for HomeTab with animation
    const ExpensesTab(),
    const BudgetTab(),
    const ReportsTab(),
    const SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Lottie.asset(
            'assets/animations/budget.json',
            height: 220,
            repeat: true,
          ),
          const SizedBox(height: 16),
          const Text(
            "Welcome to Smart Student Tracker!",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            "Track your expenses, manage your budget, and reach your savings goals.",
            style: TextStyle(fontSize: 16, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(140, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.attach_money, color: Colors.white),
                label: const Text(
                  "Add Expense",
                  style: TextStyle(color: Colors.white),
                ),
                onPressed: () => _onItemTapped(1),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(140, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(
                  Icons.account_balance_wallet,
                  color: Colors.white,
                ),
                label: const Text(
                  "Set Budget",
                  style: TextStyle(color: Colors.white),
                ),
                onPressed: () => _onItemTapped(2),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(140, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.bar_chart, color: Colors.white),
                label: const Text(
                  "View Reports",
                  style: TextStyle(color: Colors.white),
                ),
                onPressed: () => _onItemTapped(3),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Replace first tab with custom home tab
    _screens[0] = _buildHomeTab();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:
          isDarkMode
              ? ThemeData.dark().copyWith(
                primaryColor: Colors.green.shade900,
                scaffoldBackgroundColor: const Color(0xFF121212),
                bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                  backgroundColor: Color(0xFF1E1E1E),
                  selectedItemColor: Colors.greenAccent,
                ),
              )
              : ThemeData.light().copyWith(
                primaryColor: Colors.green.shade900,
                scaffoldBackgroundColor: Colors.white,
                bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                  backgroundColor: Colors.white,
                  selectedItemColor: Colors.green,
                ),
              ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Smart Student Tracker"),
          actions: [
            IconButton(
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: _toggleTheme,
            ),
          ],
          backgroundColor: Colors.green.shade900,
        ),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _screens[_selectedIndex],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.attach_money),
              label: 'Expenses',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet),
              label: 'Budget',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: 'Reports',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
