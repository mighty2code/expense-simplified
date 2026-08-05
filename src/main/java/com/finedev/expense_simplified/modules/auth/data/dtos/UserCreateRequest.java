package com.finedev.expense_simplified.modules.auth.data.dtos;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UserCreateRequest {
    private String username;
    private String email;
    private String password;
}
