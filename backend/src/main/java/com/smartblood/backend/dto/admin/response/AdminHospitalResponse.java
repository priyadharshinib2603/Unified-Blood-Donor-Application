package com.smartblood.backend.dto.admin.response;

import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminHospitalResponse {

    // ==========================================
    // Primary Information
    // ==========================================

    private Long id;


    // ==========================================
    // Basic Hospital Information
    // ==========================================

    private String hospitalName;

    private HospitalType hospitalType;

    private String registrationNumber;

    private String licenseNumber;


    // ==========================================
    // Contact Information
    // ==========================================

    private String email;

    private String phoneNumber;

    private String emergencyContact;


    // ==========================================
    // Address Information
    // ==========================================

    private String address;

    private String district;

    private String city;

    private String state;

    private String pincode;


    // ==========================================
    // Facilities
    // ==========================================

    private Boolean bloodBankAvailable;

    private Boolean emergencyAvailable;

    private Boolean traumaCenter;

    private Boolean icuAvailable;

    private Boolean organDonationCenter;

    private Boolean acceptsEmergencyRequests;

    private Boolean is24x7Available;


    // ==========================================
    // Capacity
    // ==========================================

    private Integer totalBeds;

    private Integer icuBeds;


    // ==========================================
    // Hospital Statistics
    // ==========================================

    private Integer totalBloodRequests;

    private Integer successfulMatches;

    private Double averageResponseTimeMinutes;

    private Double aiPriorityScore;

    private Double hospitalRating;


    // ==========================================
    // Status
    // ==========================================

    private HospitalStatus hospitalStatus;

    private HospitalVerificationStatus verificationStatus;

    private Boolean active;


    // ==========================================
    // Audit Information
    // ==========================================

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}