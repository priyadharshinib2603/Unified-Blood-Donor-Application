package com.smartblood.backend.dto.admin.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminHospitalListResponse {

    // ==========================================
    // Hospital Records
    // ==========================================

    private List<AdminHospitalResponse> hospitals;


    // ==========================================
    // Pagination Information
    // ==========================================

    private int currentPage;

    private int totalPages;

    private long totalHospitals;


    // ==========================================
    // Result Information
    // ==========================================

    private boolean hasNext;

    private boolean hasPrevious;
}