package com.finedev.expense_simplified.modules.auth.data.dtos;

import com.finedev.expense_simplified.modules.auth.data.models.UserEntity;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UserResponse {
    private Long id;
    private String username;
    private String email;
    private boolean enabled;

    public static UserResponse fromEntity(UserEntity entity) {
        UserResponse response = new UserResponse();
        response.setId(entity.getId());
        response.setUsername(entity.getUsername());
        response.setEmail(entity.getEmail());
        response.setEnabled(entity.isEnabled());
        return response;
    }
}
