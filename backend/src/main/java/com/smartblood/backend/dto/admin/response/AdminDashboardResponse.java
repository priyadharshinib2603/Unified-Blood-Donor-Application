package com.smartblood.backend.dto.admin.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminDashboardResponse {

    // ==========================================================
    // DONOR STATISTICS
    // ==========================================================

    private long totalDonors;

    private long activeDonors;

    private long eligibleDonors;

    private long availableDonors;


    // ==========================================================
    // HOSPITAL STATISTICS
    // ==========================================================

    private long totalHospitals;

    private long activeHospitals;

    private long pendingHospitalVerifications;


    // ==========================================================
    // BLOOD BANK STATISTICS
    // ==========================================================

    private long totalBloodBanks;

    private long activeBloodBanks;

    private long pendingBloodBankVerifications;


    // ==========================================================
    // BLOOD REQUEST STATISTICS
    // ==========================================================

    private long totalBloodRequests;

    private long activeBloodRequests;

    private long pendingBloodRequests;

    private long emergencyBloodRequests;


    // ==========================================================
    // AI STATISTICS
    // ==========================================================

    private long aiProcessedRequests;

    private long aiUnprocessedRequests;


    // ==========================================================
    // SYSTEM SUMMARY
    // ==========================================================

    private long totalRegisteredUsers;
}