import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_simplified/core/utils/extensions.dart';
import 'package:expense_simplified/presentation/dashboard/bloc/bloc.dart';
import 'package:expense_simplified/presentation/home/views/view.dart';

// ─── Placeholder screens for other tabs ───────────────────────────────────────

class _TransactionsScreen extends StatelessWidget {
  const _TransactionsScreen();
  @override
  Widget build(BuildContext context) => const _EmptyTabScreen(label: 'Transactions');
}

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
    _NavItem(icon: Icons.home_rounded, label: 'Home'),
    _NavItem(icon: Icons.receipt_long_rounded, label: 'Transactions'),
    _NavItem(icon: Icons.pie_chart_rounded, label: 'Analytics'),
    _NavItem(icon: Icons.account_balance_wallet_rounded, label: 'Budget'),
    _NavItem(icon: Icons.person_rounded, label: 'Profile'),
  ];

  static const List<Widget> _screens = [
    HomeScreen(),
    _TransactionsScreen(),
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
            body: IndexedStack(
              index: state.selectedIndex,
              children: _screens,
            ),
            bottomNavigationBar: _AppBottomNavBar(
              selectedIndex: state.selectedIndex,
              items: _navItems,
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
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}

class _AppBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final List<_NavItem> items;
  final ValueChanged<int> onTap;

  const _AppBottomNavBar({
    required this.selectedIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onTap,
      backgroundColor: theme.colorScheme.surface,
      indicatorColor: theme.colorScheme.primary.op(0.15),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      animationDuration: const Duration(milliseconds: 400),
      destinations: items.map((item) {
        return NavigationDestination(
          icon: Icon(item.icon, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
          selectedIcon: Icon(item.icon, color: theme.colorScheme.primary),
          label: item.label,
        );
      }).toList(),
    );
  }
}
