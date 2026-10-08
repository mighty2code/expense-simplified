package com.finedev.expense_simplified.modules.auth.services;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import com.finedev.expense_simplified.modules.auth.data.dtos.UserLoginRequest;
import com.finedev.expense_simplified.modules.auth.data.models.UserEntity;

public interface UserService {
    UserEntity register(UserEntity user);
    UserEntity login(UserLoginRequest request);
    Optional<UserEntity> getUserById(UUID id);
    Optional<UserEntity> getUserByEmail(String email);
    List<UserEntity> getAllUsers();
    void deleteUser(UUID id);
}
