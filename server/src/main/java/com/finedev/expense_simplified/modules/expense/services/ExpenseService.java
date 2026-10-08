package com.finedev.expense_simplified.modules.expense.services;

import com.finedev.expense_simplified.modules.expense.data.dtos.ExpenseRequest;
import com.finedev.expense_simplified.modules.expense.data.dtos.ExpenseResponse;
import java.util.List;
import java.util.UUID;

public interface ExpenseService {
    ExpenseResponse createExpense(ExpenseRequest request);
    ExpenseResponse getExpenseById(UUID id);
    List<ExpenseResponse> getAllExpenses();
    ExpenseResponse updateExpense(UUID id, ExpenseRequest request);
    void deleteExpense(UUID id);
}
