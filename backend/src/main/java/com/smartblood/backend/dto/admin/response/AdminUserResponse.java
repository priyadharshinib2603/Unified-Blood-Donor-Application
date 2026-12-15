package com.smartblood.backend.dto.admin.response;

import com.smartblood.backend.enums.common.UserRole;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminUserResponse {

    // ==========================================
    // PRIMARY INFORMATION
    // ==========================================

    private Long id;


    // ==========================================
    // USER INFORMATION
    // ==========================================

    private String email;

    private UserRole role;

    private Boolean enabled;


    // ==========================================
    // AUDIT INFORMATION
    // ==========================================

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}