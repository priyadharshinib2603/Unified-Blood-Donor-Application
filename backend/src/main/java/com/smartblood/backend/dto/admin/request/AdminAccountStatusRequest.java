package com.smartblood.backend.dto.admin.request;

import jakarta.validation.constraints.NotNull;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminAccountStatusRequest {

    // ==========================================
    // ACCOUNT STATUS
    // ==========================================
    //
    // true  -> enable account
    // false -> disable account
    //
    // ==========================================

    @NotNull(message = "Account status is required")
    private Boolean enabled;
}