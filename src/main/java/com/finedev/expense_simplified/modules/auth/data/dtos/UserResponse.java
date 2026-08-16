package com.finedev.expense_simplified.modules.auth.data.dtos;

import java.util.UUID;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.finedev.expense_simplified.modules.auth.data.models.UserEntity;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UserResponse {
    private UUID id;
    private String name;
    private String username;
    private String email;

    @JsonInclude(JsonInclude.Include.NON_NULL)
    private String token;
    private boolean enabled;

    public static UserResponse fromEntity(UserEntity entity) {
        return fromEntity(entity, null);
    }

    public static UserResponse fromEntity(UserEntity entity, String token) {
        UserResponse response = new UserResponse();
        response.setId(entity.getId());
        response.setName(entity.getName());
        response.setUsername(entity.getUsername());
        response.setEmail(entity.getEmail());
        response.setEnabled(entity.isEnabled());
        response.setToken(token);
        return response;
    }
}
