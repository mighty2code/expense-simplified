import 'package:equatable/equatable.dart';
import 'package:expense_simplified/data/models/response/category_response.dart';
import 'package:expense_simplified/data/models/response/expense_response.dart';

abstract class AddExpenseEvent extends Equatable {
  const AddExpenseEvent();
  @override
  List<Object?> get props => [];
}

/// Load categories on screen init.
class LoadCategories extends AddExpenseEvent {
  const LoadCategories();
}

/// User selected a category from the dropdown.
class CategorySelected extends AddExpenseEvent {
  final CategoryResponse? category;
  const CategorySelected(this.category);
  @override
  List<Object?> get props => [category];
}

/// Submit form — handles both create and edit.
class ExpenseSubmitted extends AddExpenseEvent {
  final String purpose;
  final String amount;
  final String? description;
  final CategoryResponse? selectedCategory;
  final String categoryText;
  /// Non-null when editing an existing expense.
  final ExpenseResponse? existingExpense;

  const ExpenseSubmitted({
    required this.purpose,
    required this.amount,
    this.description,
    this.selectedCategory,
    required this.categoryText,
    this.existingExpense,
  });

  bool get isEdit => existingExpense != null;

  @override
  List<Object?> get props => [purpose, amount, description, selectedCategory, categoryText, existingExpense];
}

// ── Expense List Events ───────────────────────────────────────────────────────

abstract class ExpenseListEvent extends Equatable {
  const ExpenseListEvent();
  @override
  List<Object?> get props => [];
}

class LoadExpenses extends ExpenseListEvent {
  const LoadExpenses();
}

class DeleteExpense extends ExpenseListEvent {
  final String expenseId;
  const DeleteExpense(this.expenseId);
  @override
  List<Object?> get props => [expenseId];
}
