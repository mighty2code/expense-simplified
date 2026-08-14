package com.finedev.expense_simplified.modules.auth.data.dtos;

public record UserRegisterRequest(
        String name,
        String username,
        String email,
        String password) {
}
