package com.smartblood.backend.dto.bloodbank.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class BloodBankStatisticsResponse {

    // ==========================================
    // Overall Statistics
    // ==========================================

    private long totalBloodBanks;

    private long activeBloodBanks;

    private long verifiedBloodBanks;


    // ==========================================
    // Blood Bank Type Statistics
    // ==========================================

    private long governmentBloodBanks;

    private long privateBloodBanks;

    private long hospitalBloodBanks;


    // ==========================================
    // Location Statistics
    // ==========================================

    private long cityCount;

    private long districtCount;

    private long stateCount;


    // ==========================================
    // Facility Statistics
    // ==========================================

    private long componentSeparationCount;

    private long emergencyServiceCount;

    private long storageFacilityCount;

    private long available24x7Count;


    // ==========================================
    // Emergency Level Statistics
    // ==========================================

    private long emergencyLevel1Count;

    private long emergencyLevel2Count;

    private long emergencyLevel3Count;

    private long emergencyLevel4Count;

    private long emergencyLevel5Count;
}