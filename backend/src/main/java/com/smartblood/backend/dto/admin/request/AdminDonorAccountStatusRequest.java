package com.smartblood.backend.dto.admin.request;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminDonorAccountStatusRequest {

    // ==========================================
    // ACCOUNT STATUS
    // ==========================================
    //
    // true  -> donor can log in
    // false -> donor cannot log in
    //
    // This modifies:
    //
    // User.enabled
    //
    // It does NOT modify:
    //
    // Donor.active
    //
    // ==========================================

    @NotNull(message = "Account status is required")
    private Boolean enabled;
}