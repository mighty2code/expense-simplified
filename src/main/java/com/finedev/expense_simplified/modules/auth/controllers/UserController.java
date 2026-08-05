package com.finedev.expense_simplified.modules.auth.controllers;

import com.finedev.expense_simplified.core.dto.ApiResponse;
import com.finedev.expense_simplified.modules.auth.data.dtos.UserCreateRequest;
import com.finedev.expense_simplified.modules.auth.data.dtos.UserResponse;
import com.finedev.expense_simplified.modules.auth.data.models.UserEntity;
import com.finedev.expense_simplified.modules.auth.services.UserService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/users")
public class UserController {

    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    @PostMapping("/signup")
    public ResponseEntity<ApiResponse<UserResponse>> createUser(@RequestBody UserCreateRequest request) {
        UserEntity user = new UserEntity();
        user.setUsername(request.getUsername());
        user.setEmail(request.getEmail());
        user.setPassword(request.getPassword());
        
        UserEntity createdUser = userService.createUser(user);
        UserResponse userResponse = UserResponse.fromEntity(createdUser);
        
        return ResponseEntity.ok(ApiResponse.success(userResponse, "User created successfully"));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<UserResponse>> getUserById(@PathVariable Long id) {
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
    public ResponseEntity<ApiResponse<Void>> deleteUser(@PathVariable Long id) {
        userService.deleteUser(id);
        return ResponseEntity.ok(ApiResponse.success(null, "User deleted successfully"));
    }
}
