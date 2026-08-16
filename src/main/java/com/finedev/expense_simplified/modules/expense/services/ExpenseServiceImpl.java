package com.finedev.expense_simplified.modules.expense.services;

import com.finedev.expense_simplified.modules.expense.data.dtos.CategoryResponse;
import com.finedev.expense_simplified.modules.expense.data.dtos.ExpenseRequest;
import com.finedev.expense_simplified.modules.expense.data.dtos.ExpenseResponse;
import com.finedev.expense_simplified.modules.expense.data.models.CategoryEntity;
import com.finedev.expense_simplified.modules.expense.data.models.ExpenseEntity;
import com.finedev.expense_simplified.modules.expense.data.repositories.CategoryRepository;
import com.finedev.expense_simplified.modules.expense.data.repositories.ExpenseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class ExpenseServiceImpl implements ExpenseService {

    @Autowired
    private ExpenseRepository expenseRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @Override
    public ExpenseResponse createExpense(ExpenseRequest request) {
        CategoryEntity category = categoryRepository.findById(request.getCategoryId())
                .orElseThrow(() -> new RuntimeException("Category not found"));

        ExpenseEntity expense = ExpenseEntity.builder()
                .purpose(request.getPurpose())
                .description(request.getDescription())
                .amount(request.getAmount())
                .category(category)
                .build();

        expense = expenseRepository.save(expense);
        return mapToResponse(expense);
    }

    @Override
    public ExpenseResponse getExpenseById(UUID id) {
        ExpenseEntity expense = expenseRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Expense not found"));
        return mapToResponse(expense);
    }

    @Override
    public List<ExpenseResponse> getAllExpenses() {
        return expenseRepository.findAll().stream()
                .map(this::mapToResponse)
                .collect(Collectors.toList());
    }

    @Override
    public ExpenseResponse updateExpense(UUID id, ExpenseRequest request) {
        ExpenseEntity expense = expenseRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Expense not found"));

        CategoryEntity category = categoryRepository.findById(request.getCategoryId())
                .orElseThrow(() -> new RuntimeException("Category not found"));

        expense.setPurpose(request.getPurpose());
        expense.setDescription(request.getDescription());
        expense.setAmount(request.getAmount());
        expense.setCategory(category);

        expense = expenseRepository.save(expense);
        return mapToResponse(expense);
    }

    @Override
    public void deleteExpense(UUID id) {
        ExpenseEntity expense = expenseRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Expense not found"));
        expenseRepository.delete(expense);
    }

    private ExpenseResponse mapToResponse(ExpenseEntity expense) {
        CategoryResponse categoryResponse = CategoryResponse.builder()
                .id(expense.getCategory().getId())
                .name(expense.getCategory().getName())
                .description(expense.getCategory().getDescription())
                .build();

        return ExpenseResponse.builder()
                .id(expense.getId())
                .purpose(expense.getPurpose())
                .description(expense.getDescription())
                .amount(expense.getAmount())
                .category(categoryResponse)
                .createdAt(expense.getCreatedAt())
                .updatedAt(expense.getUpdatedAt())
                .build();
    }
}
