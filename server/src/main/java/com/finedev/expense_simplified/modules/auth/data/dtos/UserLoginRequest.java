package com.finedev.expense_simplified.modules.auth.data.dtos;

public record UserLoginRequest(
        String usernameOrEmail,
        String password) {
}
