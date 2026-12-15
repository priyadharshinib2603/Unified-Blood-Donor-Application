package com.smartblood.backend.dto.admin.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminBloodBankListResponse {

    // ==========================================
    // BLOOD BANK LIST
    // ==========================================

    private List<AdminBloodBankResponse> bloodBanks;


    // ==========================================
    // PAGINATION
    // ==========================================

    private int currentPage;

    private int totalPages;

    private long totalBloodBanks;

    private boolean hasNext;

    private boolean hasPrevious;
}