import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_simplified/core/utils/extensions.dart';
import 'package:expense_simplified/core/widgets/app_scaffold.dart';
import 'package:expense_simplified/core/widgets/app_text_form_field.dart';
import 'package:expense_simplified/core/widgets/app_button.dart';
import 'package:expense_simplified/core/widgets/app_drop_down.dart';
import 'package:expense_simplified/core/widgets/custom_app_bar.dart';
import 'package:expense_simplified/data/models/response/category_response.dart';
import 'package:expense_simplified/data/models/response/expense_response.dart';
import 'package:expense_simplified/domain/repositories/expense_repository.dart';
import 'package:expense_simplified/presentation/expense/bloc/add_expense_bloc.dart';

/// Shared screen for both creating and editing an expense.
/// Pass [isEdit] = true and [existingExpense] to pre-fill and call PUT instead of POST.
class AddExpenseScreen extends StatelessWidget {
  final bool isEdit;
  final ExpenseResponse? existingExpense;

  const AddExpenseScreen({
    super.key,
    this.isEdit = false,
    this.existingExpense,
  }) : assert(!isEdit || existingExpense != null, 'existingExpense is required when isEdit is true');

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddExpenseBloc(context.read<ExpenseRepository>())
        ..add(const LoadCategories()),
      child: _AddExpenseView(isEdit: isEdit, existingExpense: existingExpense),
    );
  }
}

class _AddExpenseView extends StatefulWidget {
  final bool isEdit;
  final ExpenseResponse? existingExpense;

  const _AddExpenseView({required this.isEdit, this.existingExpense});

  @override
  State<_AddExpenseView> createState() => _AddExpenseViewState();
}

class _AddExpenseViewState extends State<_AddExpenseView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _purposeController;
  late final TextEditingController _amountController;
  late final TextEditingController _categoryTextController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    // Pre-fill controllers when editing
    final e = widget.existingExpense;
    _purposeController = TextEditingController(text: e?.purpose ?? '');
    _amountController = TextEditingController(text: e?.amount?.toString() ?? '');
    _categoryTextController = TextEditingController(text: e?.category?.name ?? '');
    _descriptionController = TextEditingController(text: e?.description ?? '');
  }

  @override
  void dispose() {
    _purposeController.dispose();
    _amountController.dispose();
    _categoryTextController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit(CategoryResponse? selectedCategory) {
    if (!_formKey.currentState!.validate()) return;

    final categoryText = _categoryTextController.text.trim();
    if (categoryText.isEmpty && selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select or type a category')),
      );
      return;
    }

    context.read<AddExpenseBloc>().add(
          ExpenseSubmitted(
            purpose: _purposeController.text,
            amount: _amountController.text,
            description: _descriptionController.text,
            selectedCategory: selectedCategory,
            categoryText: categoryText,
            existingExpense: widget.isEdit ? widget.existingExpense : null,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddExpenseBloc, AddExpenseState>(
      listener: (context, state) {
        if (state is ExpenseSubmitSuccess) {
          Navigator.of(context).pop(state.expense);
        }
      },
      builder: (context, state) {
        final isSubmitting = state is ExpenseSubmitting;
        final isLoadingCats = state is CategoriesLoading || state is AddExpenseInitial;

        List<CategoryResponse> categories = [];
        CategoryResponse? selectedCategory;

        if (state is CategoriesLoaded) {
          categories = state.categories;
          selectedCategory = state.selectedCategory;
        } else if (state is ExpenseSubmitting) {
          categories = state.categories;
          selectedCategory = state.selectedCategory;
        } else if (state is AddExpenseError) {
          categories = state.categories;
        }

        // Pre-select category when editing and categories are freshly loaded
        if (widget.isEdit && state is CategoriesLoaded && state.selectedCategory == null) {
          final preselect = categories.where(
            (c) => c.id == widget.existingExpense?.category?.id,
          ).firstOrNull;
          if (preselect != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.read<AddExpenseBloc>().add(CategorySelected(preselect));
            });
          }
        }

        return AppScaffold(
          isScreenLoading: isSubmitting,
          appBar: CustomAppBar(title: widget.isEdit ? 'Edit Expense' : 'Add Expense'),
          body: isLoadingCats
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppTextFormField(
                          label: 'Purpose',
                          hintText: 'e.g. Grocery, Fuel',
                          controller: _purposeController,
                          leadingIcon: Icons.edit_note_rounded,
                          validator: (val) => val == null || val.trim().isEmpty ? 'Purpose is required' : null,
                        ),
                        24.verticalGap,
                        AppTextFormField(
                          label: 'Amount',
                          hintText: '0.00',
                          controller: _amountController,
                          leadingIcon: Icons.currency_rupee_rounded,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) return 'Amount is required';
                            if (double.tryParse(val) == null) return 'Enter a valid number';
                            return null;
                          },
                        ),
                        24.verticalGap,
                        // ── Category: dropdown for existing + text field for new ──
                        if (categories.isNotEmpty)
                          AppDropdown<CategoryResponse>(
                            label: 'Category',
                            hintText: 'Select existing category',
                            items: categories,
                            value: selectedCategory,
                            itemLabel: (c) => c.name ?? 'Unknown',
                            leadingIcon: Icons.category_rounded,
                            onChanged: (cat) {
                              context.read<AddExpenseBloc>().add(CategorySelected(cat));
                              _categoryTextController.text = cat?.name ?? '';
                            },
                          ),
                        if (selectedCategory == null) ...[
                          if (categories.isNotEmpty) 16.verticalGap,
                          AppTextFormField(
                            label: categories.isEmpty ? 'Category' : 'Or create new category',
                            hintText: 'Type new category name',
                            controller: _categoryTextController,
                            leadingIcon: Icons.add_circle_outline_rounded,
                          ),
                        ],
                        24.verticalGap,
                        AppTextFormField(
                          label: 'Description',
                          hintText: 'Optional note',
                          controller: _descriptionController,
                          leadingIcon: Icons.notes_rounded,
                        ),
                        40.verticalGap,
                        AppButton(
                          title: widget.isEdit ? 'Update Expense' : 'Save Expense',
                          onTap: isSubmitting ? null : () => _submit(selectedCategory),
                        ),
                        20.verticalGap,
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
