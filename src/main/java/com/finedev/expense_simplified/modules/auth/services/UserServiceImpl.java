package com.finedev.expense_simplified.modules.auth.services;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.finedev.expense_simplified.modules.auth.data.dtos.UserLoginRequest;
import com.finedev.expense_simplified.modules.auth.data.models.UserEntity;
import com.finedev.expense_simplified.modules.auth.data.repositories.UserRepository;

@Service
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    public UserServiceImpl(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public UserEntity register(UserEntity user) {
        if (userRepository.existsByEmail(user.getEmail())) {
            throw new RuntimeException("Email already exists");
        }
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        return userRepository.save(user);
    }

    @Override
    public UserEntity login(UserLoginRequest request) {
        String identifier = request.usernameOrEmail();
        boolean isEmail = identifier != null && identifier.contains("@");

        Optional<UserEntity> userOptional = isEmail
                ? userRepository.findByEmail(identifier)
                : userRepository.findByUsername(identifier);

        if (!userOptional.isPresent()) {
            if (isEmail) {
                throw new RuntimeException("Email does not exist");
            } else {
                throw new RuntimeException("Username does not exist");
            }
        }

        UserEntity userData = userOptional.get();

        if (!passwordEncoder.matches(request.password(), userData.getPassword())) {
            throw new RuntimeException("Invalid credentials");
        }

        return userData;
    }

    @Override
    public Optional<UserEntity> getUserById(UUID id) {
        return userRepository.findById(id);
    }

    @Override
    public Optional<UserEntity> getUserByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    @Override
    public List<UserEntity> getAllUsers() {
        return userRepository.findAll();
    }

    @Override
    public void deleteUser(UUID id) {
        userRepository.deleteById(id);
    }
}
