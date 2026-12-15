package com.smartblood.backend.dto.admin.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminUserListResponse {

    // ==========================================
    // USER RECORDS
    // ==========================================

    private List<AdminUserResponse> users;


    // ==========================================
    // PAGINATION INFORMATION
    // ==========================================

    private int currentPage;

    private int totalPages;

    private long totalUsers;

    private boolean hasNext;

    private boolean hasPrevious;
}