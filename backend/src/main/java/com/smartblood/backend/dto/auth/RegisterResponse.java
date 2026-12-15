package com.smartblood.backend.dto.auth;

import com.smartblood.backend.enums.common.UserRole;
import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class RegisterResponse {

    private Long id;
    private String email;
    private UserRole role;
    private String message;
}