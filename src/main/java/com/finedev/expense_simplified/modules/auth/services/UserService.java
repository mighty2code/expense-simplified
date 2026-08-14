package com.finedev.expense_simplified.modules.auth.services;

import com.finedev.expense_simplified.modules.auth.data.models.UserEntity;
import java.util.List;
import java.util.Optional;

import com.finedev.expense_simplified.modules.auth.data.dtos.UserLoginRequest;

public interface UserService {
    UserEntity register(UserEntity user);
    UserEntity login(UserLoginRequest request);
    Optional<UserEntity> getUserById(Long id);
    Optional<UserEntity> getUserByEmail(String email);
    List<UserEntity> getAllUsers();
    void deleteUser(Long id);
}
