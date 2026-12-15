package com.smartblood.backend.dto.admin.request;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminDonorActiveRequest {

    // ==========================================
    // DONOR PROFILE STATUS
    // ==========================================
    //
    // true  -> donor profile is active
    // false -> donor profile is deactivated
    //
    // This modifies:
    //
    // Donor.active
    //
    // It does NOT modify:
    //
    // User.enabled
    //
    // ==========================================

    @NotNull(message = "Donor active status is required")
    private Boolean active;
}