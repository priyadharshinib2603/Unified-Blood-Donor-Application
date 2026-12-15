package com.smartblood.backend.dto.admin.response;

import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminBloodBankResponse {

    // ==========================================
    // PRIMARY INFORMATION
    // ==========================================

    private Long id;


    // ==========================================
    // BASIC INFORMATION
    // ==========================================

    private String bloodBankName;

    private BloodBankType bloodBankType;

    private String registrationNumber;

    private String licenseNumber;


    // ==========================================
    // CONTACT INFORMATION
    // ==========================================

    private String email;

    private String phoneNumber;

    private String emergencyContact;


    // ==========================================
    // ADDRESS INFORMATION
    // ==========================================

    private String address;

    private String district;

    private String city;

    private String state;

    private String pincode;


    // ==========================================
    // GPS LOCATION
    // ==========================================

    private Double latitude;

    private Double longitude;


    // ==========================================
    // ASSOCIATED HOSPITAL
    // ==========================================

    private Long hospitalId;

    private String hospitalName;


    // ==========================================
    // FACILITIES
    // ==========================================

    private Boolean componentSeparationAvailable;

    private Boolean emergencyServiceAvailable;

    private Boolean storageFacilityAvailable;

    private Boolean is24x7Available;

    private Integer emergencyLevel;


    // ==========================================
    // AI STATISTICS
    // ==========================================

    private Double aiPriorityScore;

    private Double bloodBankRating;


    // ==========================================
    // STATUS
    // ==========================================

    private BloodBankStatus bloodBankStatus;

    private HospitalVerificationStatus verificationStatus;

    private Boolean active;


    // ==========================================
    // AUDIT INFORMATION
    // ==========================================

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}