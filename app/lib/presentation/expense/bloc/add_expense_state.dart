import 'package:equatable/equatable.dart';
import 'package:expense_simplified/data/models/response/category_response.dart';
import 'package:expense_simplified/data/models/response/expense_response.dart';

// ── Add / Edit Expense States ─────────────────────────────────────────────────

abstract class AddExpenseState extends Equatable {
  const AddExpenseState();
  @override
  List<Object?> get props => [];
}

class AddExpenseInitial extends AddExpenseState {
  const AddExpenseInitial();
}

class CategoriesLoading extends AddExpenseState {
  const CategoriesLoading();
}

class CategoriesLoaded extends AddExpenseState {
  final List<CategoryResponse> categories;
  final CategoryResponse? selectedCategory;

  const CategoriesLoaded({required this.categories, this.selectedCategory});

  CategoriesLoaded copyWith({List<CategoryResponse>? categories, CategoryResponse? selectedCategory, bool clearSelection = false}) {
    return CategoriesLoaded(
      categories: categories ?? this.categories,
      selectedCategory: clearSelection ? null : (selectedCategory ?? this.selectedCategory),
    );
  }

  @override
  List<Object?> get props => [categories, selectedCategory];
}

class ExpenseSubmitting extends AddExpenseState {
  final List<CategoryResponse> categories;
  final CategoryResponse? selectedCategory;
  const ExpenseSubmitting({required this.categories, this.selectedCategory});
  @override
  List<Object?> get props => [categories, selectedCategory];
}

class ExpenseSubmitSuccess extends AddExpenseState {
  final ExpenseResponse expense;
  final String message;
  final bool wasEdit;
  const ExpenseSubmitSuccess({required this.expense, required this.message, this.wasEdit = false});
  @override
  List<Object?> get props => [expense, message, wasEdit];
}

class AddExpenseError extends AddExpenseState {
  final String message;
  final List<CategoryResponse> categories;
  const AddExpenseError({required this.message, this.categories = const []});
  @override
  List<Object?> get props => [message, categories];
}

// ── Expense List States ───────────────────────────────────────────────────────

abstract class ExpenseListState extends Equatable {
  const ExpenseListState();
  @override
  List<Object?> get props => [];
}

class ExpenseListInitial extends ExpenseListState {
  const ExpenseListInitial();
}

class ExpenseListLoading extends ExpenseListState {
  const ExpenseListLoading();
}

class ExpenseListLoaded extends ExpenseListState {
  final List<ExpenseResponse> expenses;
  const ExpenseListLoaded(this.expenses);
  @override
  List<Object?> get props => [expenses];
}

class ExpenseDeleting extends ExpenseListState {
  final List<ExpenseResponse> expenses;
  final String deletingId;
  const ExpenseDeleting({required this.expenses, required this.deletingId});
  @override
  List<Object?> get props => [expenses, deletingId];
}

class ExpenseDeleteSuccess extends ExpenseListState {
  final List<ExpenseResponse> expenses;
  const ExpenseDeleteSuccess(this.expenses);
  @override
  List<Object?> get props => [expenses];
}

class ExpenseListError extends ExpenseListState {
  final String message;
  const ExpenseListError(this.message);
  @override
  List<Object?> get props => [message];
}
