package com.finedev.expense_simplified.modules.expense.data.dtos;

import java.util.UUID;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class CategoryResponse {
    private UUID id;
    private String name;
    private String description;
}
