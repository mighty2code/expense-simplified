package com.finedev.expense_simplified.core.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class ApiResponse<T> {
    private String message;
    private int statusCode;
    private T data;
    
    public static <T> ApiResponse<T> success(T data, String message) {
        return new ApiResponse<>(message, 200, data);
    }

    public static <T> ApiResponse<T> success(T data) {
        return new ApiResponse<>("Success", 200, data);
    }

    public static <T> ApiResponse<T> error(String message, int statusCode) {
        return new ApiResponse<>(message, statusCode, null);
    }
}
