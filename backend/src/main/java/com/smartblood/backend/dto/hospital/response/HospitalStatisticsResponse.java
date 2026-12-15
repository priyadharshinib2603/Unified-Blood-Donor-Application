package com.smartblood.backend.dto.hospital.response;

import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class HospitalStatisticsResponse {

    // ==========================================
    // Hospital Information
    // ==========================================

    private Long id;

    private String hospitalName;


    // ==========================================
    // Blood Request Statistics
    // ==========================================

    private Integer totalBloodRequests;

    private Integer successfulMatches;


    // ==========================================
    // Response Performance
    // ==========================================

    private Double averageResponseTimeMinutes;


    // ==========================================
    // AI Statistics
    // ==========================================

    private Double aiPriorityScore;


    // ==========================================
    // Hospital Rating
    // ==========================================

    private Double hospitalRating;


    // ==========================================
    // Hospital Capacity
    // ==========================================

    private Integer totalBeds;

    private Integer icuBeds;


    // ==========================================
    // Hospital Facilities
    // ==========================================

    private Boolean traumaCenter;

    private Boolean icuAvailable;

    private Boolean organDonationCenter;

    private Boolean acceptsEmergencyRequests;

    private Boolean is24x7Available;


    // ==========================================
    // Hospital Status
    // ==========================================

    private HospitalStatus hospitalStatus;

    private HospitalVerificationStatus verificationStatus;
}