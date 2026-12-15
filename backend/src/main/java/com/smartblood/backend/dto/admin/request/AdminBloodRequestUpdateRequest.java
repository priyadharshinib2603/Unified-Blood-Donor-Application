package com.smartblood.backend.dto.admin.request;

import com.smartblood.backend.enums.common.RequestStatus;

import jakarta.validation.constraints.NotNull;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminBloodRequestUpdateRequest {

    // ==========================================
    // REQUEST STATUS
    // ==========================================

    @NotNull(message = "Request Status is required")
    private RequestStatus status;
}