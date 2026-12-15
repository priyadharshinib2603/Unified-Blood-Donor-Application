package com.smartblood.backend.dto.bloodbank.response;

import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


/**
 * ==========================================================
 * BLOOD BANK PROFILE RESPONSE
 * ==========================================================
 *
 * Response DTO used for displaying Blood Bank profile
 * information.
 *
 * Used for:
 *
 * 1. My Profile
 * 2. Profile Update Response
 * 3. Profile Details
 * 4. Blood Bank Dashboard/Profile View
 *
 * ==========================================================
 */

@Data
@NoArgsConstructor
@AllArgsConstructor
public class BloodBankProfileResponse {


    // ==========================================================
    // PRIMARY INFORMATION
    // ==========================================================

    private Long id;


    // ==========================================================
    // BASIC BLOOD BANK INFORMATION
    // ==========================================================

    private String bloodBankName;

    private BloodBankType bloodBankType;

    private String registrationNumber;

    private String licenseNumber;


    // ==========================================================
    // CONTACT INFORMATION
    // ==========================================================

    private String email;

    private String phoneNumber;

    private String emergencyContact;


    // ==========================================================
    // ADDRESS INFORMATION
    // ==========================================================

    private String address;

    private String district;

    private String city;

    private String state;

    private String pincode;


    // ==========================================================
    // GPS LOCATION INFORMATION
    // ==========================================================

    private Double latitude;

    private Double longitude;


    // ==========================================================
    // ASSOCIATED HOSPITAL
    // ==========================================================

    private Long hospitalId;


    // ==========================================================
    // BLOOD BANK FACILITIES
    // ==========================================================

    private Boolean componentSeparationAvailable;

    private Boolean emergencyServiceAvailable;

    private Boolean storageFacilityAvailable;

    private Boolean is24x7Available;


    // ==========================================================
    // EMERGENCY INFORMATION
    // ==========================================================

    private Integer emergencyLevel;


    // ==========================================================
    // STORAGE INFORMATION
    // ==========================================================

    private Integer totalStorageCapacity;

    private Integer availableStorageCapacity;

    private Integer lowStockAlerts;


    // ==========================================================
    // INVENTORY / REQUEST STATISTICS
    // ==========================================================

    private Integer totalBloodRequestsServed;

    private Integer successfulFulfillments;

    private Integer emergencyRequestsHandled;

    private Integer averageUnitsSuppliedPerDay;


    // ==========================================================
    // AI / RATING INFORMATION
    // ==========================================================

    private Double aiPriorityScore;

    private Double bloodBankRating;


    // ==========================================================
    // STATUS INFORMATION
    // ==========================================================

    private BloodBankStatus bloodBankStatus;

    private HospitalVerificationStatus verificationStatus;

    private Boolean active;
}