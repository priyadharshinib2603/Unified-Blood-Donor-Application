package com.smartblood.backend.dto.admin.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminBloodRequestListResponse {

    // ==========================================
    // REQUEST LIST
    // ==========================================

    private List<AdminBloodRequestResponse> requests;


    // ==========================================
    // PAGINATION
    // ==========================================

    private int currentPage;

    private int totalPages;

    private long totalRequests;

    private boolean hasNext;

    private boolean hasPrevious;
}