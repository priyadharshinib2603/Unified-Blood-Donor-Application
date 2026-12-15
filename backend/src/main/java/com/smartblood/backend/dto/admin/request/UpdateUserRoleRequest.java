package com.smartblood.backend.dto.admin.request;

import com.smartblood.backend.enums.common.UserRole;

import jakarta.validation.constraints.NotNull;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


/**
 * ==========================================================
 * UPDATE USER ROLE REQUEST
 * ==========================================================
 */

@Data
@NoArgsConstructor
@AllArgsConstructor
public class UpdateUserRoleRequest {

    @NotNull(message = "User role is required")
    private UserRole role;
}