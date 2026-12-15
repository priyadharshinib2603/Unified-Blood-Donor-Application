package com.smartblood.backend.dto.dashboard;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class DashboardDTO {

    // Donor Statistics
    private Long totalDonors;
    private Long eligibleDonors;

    // Hospital Statistics
    private Long totalHospitals;

    // Blood Bank Statistics
    private Long totalBloodBanks;

    // Blood Request Statistics
    private Long totalRequests;
    private Long pendingRequests;
    private Long fulfilledRequests;

    // Inventory Statistics
    private Long totalInventoryRecords;
    private Integer totalBloodUnits;
    private Long completedRequests;

}