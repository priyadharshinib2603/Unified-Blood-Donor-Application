package com.smartblood.backend.dto.auth;

import com.smartblood.backend.enums.common.UserRole;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class LoginResponse {

    // ==========================================
    // JWT Authentication Token
    // ==========================================

    private String token;

    // ==========================================
    // User Email
    // ==========================================

    private String email;

    // ==========================================
    // User Role
    // ==========================================

    private UserRole role;

    // ==========================================
    // Response Message
    // ==========================================

    private String message;
}