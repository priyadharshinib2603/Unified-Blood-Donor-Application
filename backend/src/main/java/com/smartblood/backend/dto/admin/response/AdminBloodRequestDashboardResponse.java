package com.smartblood.backend.dto.admin.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminBloodRequestDashboardResponse {

    // ==========================================
    // OVERALL REQUEST COUNTS
    // ==========================================

    private long totalRequests;

    private long activeRequests;

    private long inactiveRequests;


    // ==========================================
    // REQUEST STATUS COUNTS
    // ==========================================

    private long pendingRequests;

    private long approvedRequests;

    private long donorAssignedRequests;

    private long fulfilledRequests;

    private long completedRequests;

    private long rejectedRequests;

    private long cancelledRequests;

    private long expiredRequests;
}