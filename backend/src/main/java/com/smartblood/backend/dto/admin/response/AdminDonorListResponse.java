package com.smartblood.backend.dto.admin.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AdminDonorListResponse {

    // ==========================================
    // DONOR LIST
    // ==========================================

    private List<AdminDonorResponse> donors;


    // ==========================================
    // PAGINATION
    // ==========================================

    private int currentPage;

    private int pageSize;

    private long totalDonors;

    private int totalPages;


    // ==========================================
    // NAVIGATION HELPERS
    // ==========================================

    private boolean hasNext;

    private boolean hasPrevious;
}