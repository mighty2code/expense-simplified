package com.finedev.expense_simplified.modules.auth.services;

import com.finedev.expense_simplified.modules.auth.data.models.UserEntity;
import java.util.List;
import java.util.Optional;

public interface UserService {
    UserEntity createUser(UserEntity user);
    Optional<UserEntity> getUserById(Long id);
    Optional<UserEntity> getUserByEmail(String email);
    List<UserEntity> getAllUsers();
    void deleteUser(Long id);
}
