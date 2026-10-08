import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';
import 'package:expense_simplified/core/widgets/app_scaffold.dart';
import 'package:expense_simplified/core/widgets/custom_app_bar.dart';
import 'package:expense_simplified/data/models/response/expense_response.dart';
import 'package:expense_simplified/domain/repositories/expense_repository.dart';
import 'package:expense_simplified/presentation/expense/bloc/add_expense_bloc.dart';
import 'package:expense_simplified/presentation/expense/views/add_expense_screen.dart';

class ExpenseListScreen extends StatelessWidget {
  const ExpenseListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExpenseListBloc(context.read<ExpenseRepository>())
        ..add(const LoadExpenses()),
      child: const _ExpenseListView(),
    );
  }
}

class _ExpenseListView extends StatelessWidget {
  const _ExpenseListView();

  Future<void> _navigateToAdd(BuildContext context) async {
    final result = await Navigator.of(context).push<ExpenseResponse>(
      MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
    );
    if (result != null && context.mounted) {
      context.read<ExpenseListBloc>().add(const LoadExpenses());
    }
  }

  Future<void> _navigateToEdit(BuildContext context, ExpenseResponse expense) async {
    final result = await Navigator.of(context).push<ExpenseResponse>(
      MaterialPageRoute(
        builder: (_) => AddExpenseScreen(isEdit: true, existingExpense: expense),
      ),
    );
    if (result != null && context.mounted) {
      context.read<ExpenseListBloc>().add(const LoadExpenses());
    }
  }

  void _confirmDelete(BuildContext context, ExpenseResponse expense) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Expense'),
        content: Text('Are you sure you want to delete "${expense.purpose}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<ExpenseListBloc>().add(DeleteExpense(expense.id!));
            },
            child: Text('Delete', style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppScaffold(
      appBar: CustomAppBar(
        title: 'Expenses',
        showBack: false,
        actions: [
          IconButton(
            onPressed: () => _navigateToAdd(context),
            icon: const Icon(Icons.add_circle_outline_rounded),
            tooltip: 'Add Expense',
          ),
        ],
      ),
      body: BlocConsumer<ExpenseListBloc, ExpenseListState>(
        listener: (context, state) {
          if (state is ExpenseDeleteSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Expense deleted')),
            );
          }
        },
        builder: (context, state) {
          if (state is ExpenseListLoading || state is ExpenseListInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ExpenseListError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.error_outline_rounded, size: 48, color: theme.colorScheme.error),
                  16.verticalGap,
                  Text(state.message, style: AppTextStyle.afacad(color: theme.colorScheme.error)),
                  24.verticalGap,
                  TextButton.icon(
                    onPressed: () => context.read<ExpenseListBloc>().add(const LoadExpenses()),
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          List<ExpenseResponse> expenses = [];
          String? deletingId;

          if (state is ExpenseListLoaded) expenses = state.expenses;
          if (state is ExpenseDeleting) { expenses = state.expenses; deletingId = state.deletingId; }
          if (state is ExpenseDeleteSuccess) expenses = state.expenses;

          if (expenses.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.receipt_long_rounded, size: 64, color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
                  16.verticalGap,
                  Text('No expenses yet', style: AppTextStyle.afacad700(color: theme.colorScheme.onSurface.withValues(alpha: 0.5), fontSize: 18.sp)),
                  8.verticalGap,
                  Text('Tap + to add your first expense', style: AppTextStyle.afacad(color: theme.colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 14.sp)),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            itemCount: expenses.length,
            separatorBuilder: (_, _) => 10.verticalGap,
            itemBuilder: (context, index) {
              final expense = expenses[index];
              final isDeleting = deletingId == expense.id;

              return _ExpenseCard(
                expense: expense,
                isDeleting: isDeleting,
                onEdit: () => _navigateToEdit(context, expense),
                onDelete: () => _confirmDelete(context, expense),
              );
            },
          );
        },
      ),
    );
  }
}

class _ExpenseCard extends StatelessWidget {
  final ExpenseResponse expense;
  final bool isDeleting;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _ExpenseCard({
    required this.expense,
    required this.isDeleting,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: isDeleting ? 0.4 : 1.0,
      child: Card(
        margin: EdgeInsets.zero,
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          leading: CircleAvatar(
            backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.12),
            child: Icon(Icons.receipt_rounded, color: theme.colorScheme.primary, size: 20),
          ),
          title: Text(
            expense.purpose ?? '',
            style: AppTextStyle.afacad700(fontSize: 16.sp, color: theme.colorScheme.onSurface),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (expense.category?.name != null)
                Text(
                  expense.category!.name!,
                  style: AppTextStyle.afacad(fontSize: 13.sp, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                ),
              if (expense.description != null && expense.description!.isNotEmpty)
                Text(
                  expense.description!,
                  style: AppTextStyle.afacad(fontSize: 12.sp, color: theme.colorScheme.onSurface.withValues(alpha: 0.45)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
          trailing: isDeleting
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '₹${expense.amount?.toStringAsFixed(2) ?? '0.00'}',
                      style: AppTextStyle.afacad700(fontSize: 16.sp, color: theme.colorScheme.primary),
                    ),
                    8.horizontalGap,
                    PopupMenuButton<String>(
                      onSelected: (val) {
                        if (val == 'edit') onEdit();
                        if (val == 'delete') onDelete();
                      },
                      itemBuilder: (_) => [
                        const PopupMenuItem(value: 'edit', child: Text('Edit')),
                        const PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
