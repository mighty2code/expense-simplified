package com.finedev.expense_simplified.modules.expense.data.repositories;

import com.finedev.expense_simplified.modules.expense.data.models.ExpenseEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.UUID;

@Repository
public interface ExpenseRepository extends JpaRepository<ExpenseEntity, UUID> {
}
