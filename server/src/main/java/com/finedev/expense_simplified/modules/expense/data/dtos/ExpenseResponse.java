package com.finedev.expense_simplified.modules.expense.data.dtos;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class ExpenseResponse {
    private UUID id;
    private String purpose;
    private String description;
    private BigDecimal amount;
    private CategoryResponse category;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
