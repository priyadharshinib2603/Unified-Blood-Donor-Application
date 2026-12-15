package com.smartblood.backend.dto.hospital.response;

import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class HospitalDashboardResponse {

    // ==========================================
    // Hospital Information
    // ==========================================

    private Long id;

    private String hospitalName;


    // ==========================================
    // Blood Request Statistics
    // ==========================================

    private Integer totalBloodRequests;


    // ==========================================
    // Matching Statistics
    // ==========================================

    private Integer successfulMatches;


    // ==========================================
    // AI Statistics
    // ==========================================

    private Double averageResponseTimeMinutes;

    private Double aiPriorityScore;

    private Double hospitalRating;


    // ==========================================
    // Hospital Status
    // ==========================================

    private HospitalStatus hospitalStatus;

    private HospitalVerificationStatus verificationStatus;
}