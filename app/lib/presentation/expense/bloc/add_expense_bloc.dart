import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_simplified/core/utils/toast_utils.dart';
import 'package:expense_simplified/data/models/request/category_request.dart';
import 'package:expense_simplified/data/models/request/expense_request.dart';
import 'package:expense_simplified/data/models/response/expense_response.dart';
import 'package:expense_simplified/domain/repositories/expense_repository.dart';
import 'add_expense_event.dart';
import 'add_expense_state.dart';

export 'add_expense_event.dart';
export 'add_expense_state.dart';

// ── Add / Edit Expense BLoC ───────────────────────────────────────────────────

class AddExpenseBloc extends Bloc<AddExpenseEvent, AddExpenseState> {
  final ExpenseRepository _repo;

  AddExpenseBloc(this._repo) : super(const AddExpenseInitial()) {
    on<LoadCategories>(_onLoadCategories);
    on<CategorySelected>(_onCategorySelected);
    on<ExpenseSubmitted>(_onExpenseSubmitted);
  }

  Future<void> _onLoadCategories(LoadCategories event, Emitter<AddExpenseState> emit) async {
    emit(const CategoriesLoading());
    final result = await _repo.getCategories();
    result.fold(
      (failure) {
        ToastUtils.showToast(failure.message, isError: true);
        emit(AddExpenseError(message: failure.message));
      },
      (apiResponse) => emit(CategoriesLoaded(categories: apiResponse.data ?? [])),
    );
  }

  void _onCategorySelected(CategorySelected event, Emitter<AddExpenseState> emit) {
    final current = state;
    if (current is CategoriesLoaded) {
      emit(current.copyWith(selectedCategory: event.category));
    }
  }

  Future<void> _onExpenseSubmitted(ExpenseSubmitted event, Emitter<AddExpenseState> emit) async {
    final current = state;
    final categories = current is CategoriesLoaded ? current.categories : const [];
    final selectedCat = current is CategoriesLoaded ? current.selectedCategory : null;

    emit(ExpenseSubmitting(categories: List.from(categories), selectedCategory: selectedCat));

    // ── Resolve category ID ───────────────────────────────────────────────────
    String categoryId = '';
    if (event.selectedCategory != null) {
      categoryId = event.selectedCategory!.id ?? '';
    } else {
      final categoryText = event.categoryText.trim();
      final existing = categories.where(
        (c) => (c.name ?? '').toLowerCase() == categoryText.toLowerCase(),
      ).firstOrNull;

      if (existing != null) {
        categoryId = existing.id ?? '';
      } else {
        final catResult = await _repo.createCategory(CategoryRequest(name: categoryText));
        final resolved = catResult.fold(
          (f) { ToastUtils.showToast(f.message, isError: true); return null; },
          (r) => r.data?.id,
        );
        if (resolved == null || resolved.isEmpty) {
          emit(AddExpenseError(message: 'Failed to create category', categories: List.from(categories)));
          return;
        }
        categoryId = resolved;
      }
    }

    // ── Create or Update ──────────────────────────────────────────────────────
    final request = ExpenseRequest(
      purpose: event.purpose.trim(),
      description: (event.description?.trim().isEmpty ?? true) ? null : event.description!.trim(),
      categoryId: categoryId,
      amount: double.tryParse(event.amount) ?? 0.0,
    );

    final result = event.isEdit
        ? await _repo.updateExpense(event.existingExpense!.id!, request)
        : await _repo.createExpense(request);

    result.fold(
      (failure) {
        ToastUtils.showToast(failure.message, isError: true);
        emit(AddExpenseError(message: failure.message, categories: List.from(categories)));
      },
      (apiResponse) {
        final msg = apiResponse.message.isNotEmpty
            ? apiResponse.message
            : event.isEdit ? 'Expense updated!' : 'Expense added!';
        ToastUtils.showToast(msg);
        emit(ExpenseSubmitSuccess(expense: apiResponse.data!, message: msg, wasEdit: event.isEdit));
      },
    );
  }
}

// ── Expense List BLoC ─────────────────────────────────────────────────────────

class ExpenseListBloc extends Bloc<ExpenseListEvent, ExpenseListState> {
  final ExpenseRepository _repo;

  ExpenseListBloc(this._repo) : super(const ExpenseListInitial()) {
    on<LoadExpenses>(_onLoadExpenses);
    on<DeleteExpense>(_onDeleteExpense);
  }

  Future<void> _onLoadExpenses(LoadExpenses event, Emitter<ExpenseListState> emit) async {
    emit(const ExpenseListLoading());
    final result = await _repo.getExpenses();
    result.fold(
      (failure) {
        ToastUtils.showToast(failure.message, isError: true);
        emit(ExpenseListError(failure.message));
      },
      (apiResponse) => emit(ExpenseListLoaded(apiResponse.data ?? [])),
    );
  }

  Future<void> _onDeleteExpense(DeleteExpense event, Emitter<ExpenseListState> emit) async {
    final current = state;
    final currentList = current is ExpenseListLoaded ? current.expenses : <ExpenseResponse>[];

    emit(ExpenseDeleting(expenses: currentList, deletingId: event.expenseId));

    final result = await _repo.deleteExpense(event.expenseId);
    result.fold(
      (failure) {
        ToastUtils.showToast(failure.message, isError: true);
        emit(ExpenseListLoaded(currentList)); // revert to loaded
      },
      (_) {
        final updated = currentList.where((e) => e.id != event.expenseId).toList();
        ToastUtils.showToast('Expense deleted');
        emit(ExpenseDeleteSuccess(updated));
      },
    );
  }
}
