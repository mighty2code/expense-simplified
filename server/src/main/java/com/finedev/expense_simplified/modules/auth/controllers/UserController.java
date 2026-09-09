package com.finedev.expense_simplified.modules.auth.controllers;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.finedev.expense_simplified.core.dto.ApiResponse;
import com.finedev.expense_simplified.modules.auth.data.dtos.UserLoginRequest;
import com.finedev.expense_simplified.modules.auth.data.dtos.UserRegisterRequest;
import com.finedev.expense_simplified.modules.auth.data.dtos.UserResponse;
import com.finedev.expense_simplified.modules.auth.data.models.UserEntity;
import com.finedev.expense_simplified.modules.auth.services.JwtService;
import com.finedev.expense_simplified.modules.auth.services.UserService;

@RestController
@RequestMapping("/api/users")
public class UserController {

    private final UserService userService;
    private final JwtService jwtService;

    public UserController(UserService userService, JwtService jwtService) {
        this.userService = userService;
        this.jwtService = jwtService;
    }

    @PostMapping("/login")
    public ResponseEntity<ApiResponse<UserResponse>> login(@RequestBody UserLoginRequest request) {
        UserEntity loggedInUser = userService.login(request);

        final String token = jwtService.generateToken(loggedInUser);

        UserResponse userResponse = UserResponse.fromEntity(loggedInUser, token);
        
        return ResponseEntity.ok(ApiResponse.success(userResponse, "User logged in successfully"));
    }

    @PostMapping("/register")
    public ResponseEntity<ApiResponse<UserResponse>> register(@RequestBody UserRegisterRequest request) {
        UserEntity user = new UserEntity();
        user.setName(request.name());
        user.setUsername(request.username());
        user.setEmail(request.email());
        user.setPassword(request.password());
        
        UserEntity createdUser = userService.register(user);

        final String token = jwtService.generateToken(createdUser);

        UserResponse userResponse = UserResponse.fromEntity(createdUser, token);
        
        return ResponseEntity.ok(ApiResponse.success(userResponse, "User created successfully"));
    }

    @GetMapping("get-profile/{id}")
    public ResponseEntity<ApiResponse<UserResponse>> getProfile(@PathVariable UUID id) {
        return userService.getUserById(id)
                .map(UserResponse::fromEntity)
                .map(user -> ResponseEntity.ok(ApiResponse.success(user)))
                .orElseGet(() -> ResponseEntity.status(404).body(ApiResponse.error("User not found", 404)));
    }

    @GetMapping("/get-users")
    public ResponseEntity<ApiResponse<List<UserResponse>>> getAllUsers() {
        List<UserResponse> users = userService.getAllUsers().stream()
                .map(UserResponse::fromEntity)
                .collect(Collectors.toList());
        return ResponseEntity.ok(ApiResponse.success(users));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> deleteUser(@PathVariable UUID id) {
        userService.deleteUser(id);
        return ResponseEntity.ok(ApiResponse.success(null, "User deleted successfully"));
    }
}
