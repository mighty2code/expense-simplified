import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_simplified/presentation/dashboard/bloc/bloc.dart';
import 'package:expense_simplified/presentation/home/views/view.dart';
import 'package:expense_simplified/presentation/expense/views/expense_list_screen.dart';
import 'package:expense_simplified/core/widgets/glass_bottom_bar.dart';

// Placeholder screens for unbuilt tabs
class _AnalyticsScreen extends StatelessWidget {
  const _AnalyticsScreen();
  @override
  Widget build(BuildContext context) => const _EmptyTabScreen(label: 'Analytics');
}

class _BudgetScreen extends StatelessWidget {
  const _BudgetScreen();
  @override
  Widget build(BuildContext context) => const _EmptyTabScreen(label: 'Budget');
}

class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen();
  @override
  Widget build(BuildContext context) => const _EmptyTabScreen(label: 'Profile');
}

class _EmptyTabScreen extends StatelessWidget {
  final String label;
  const _EmptyTabScreen({required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Text(
          label,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }
}

// ─── Dashboard Shell ──────────────────────────────────────────────────────────

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const List<_NavItem> _navItems = [
    _NavItem(icon: Icon(Icons.home_rounded), label: 'Home'),
    _NavItem(icon: Icon(Icons.receipt_long_rounded), label: 'Transactions'),
    _NavItem(icon: Icon(Icons.pie_chart_rounded), label: 'Analytics'),
    _NavItem(icon: Icon(Icons.account_balance_wallet_rounded), label: 'Budget'),
    _NavItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
  ];

  static const List<Widget> _screens = [
    HomeScreen(),
    ExpenseListScreen(),
    _AnalyticsScreen(),
    _BudgetScreen(),
    _ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DashboardBloc(),
      child: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return Scaffold(
            extendBody: true, // Allow body to extend behind the bottom bar for glass effect
            body: IndexedStack(
              index: state.selectedIndex,
              children: _screens,
            ),
            bottomNavigationBar: GlassBottomNavigation(
              selectedIndex: state.selectedIndex,
              icons: _navItems.map((e) => e.icon).toList(),
              iconNames: _navItems.map((e) => e.label).toList(),
              onTap: (i) =>
                  context.read<DashboardBloc>().add(DashboardTabChanged(i)),
            ),
          );
        },
      ),
    );
  }
}

// ─── Bottom Nav Bar ───────────────────────────────────────────────────────────

class _NavItem {
  final Widget icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}

