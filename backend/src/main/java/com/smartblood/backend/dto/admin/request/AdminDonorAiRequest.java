package com.smartblood.backend.dto.admin.request;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminDonorAiRequest {

    // ==========================================
    // AI RECOMMENDATION STATUS
    // ==========================================
    //
    // true  -> donor can be included in
    //          AI recommendations
    //
    // false -> donor will not be included
    //          in AI recommendations
    //
    // This modifies:
    //
    // Donor.aiEnabled
    //
    // It does NOT modify:
    //
    // Donor.eligible
    // Donor.available
    // Donor.active
    //
    // ==========================================

    @NotNull(message = "AI status is required")
    private Boolean aiEnabled;
}