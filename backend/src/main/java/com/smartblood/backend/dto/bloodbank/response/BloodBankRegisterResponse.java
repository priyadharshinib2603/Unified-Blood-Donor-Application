package com.smartblood.backend.dto.bloodbank.response;

import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


/**
 * ==========================================================
 * BLOOD BANK REGISTER RESPONSE
 * ==========================================================
 *
 * Response DTO returned after successful Blood Bank
 * registration.
 *
 * ==========================================================
 */

@Data
@NoArgsConstructor
@AllArgsConstructor
public class BloodBankRegisterResponse {


    // ==========================================================
    // PRIMARY INFORMATION
    // ==========================================================

    private Long id;


    // ==========================================================
    // BASIC INFORMATION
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
    // GPS LOCATION
    // ==========================================================

    private Double latitude;

    private Double longitude;


    // ==========================================================
    // FACILITIES
    // ==========================================================

    private Boolean componentSeparationAvailable;

    private Boolean emergencyServiceAvailable;

    private Boolean storageFacilityAvailable;

    private Boolean is24x7Available;


    // ==========================================================
    // STORAGE INFORMATION
    // ==========================================================

    private Integer totalStorageCapacity;

    private Integer availableStorageCapacity;

    private Integer lowStockAlerts;


    // ==========================================================
    // STATUS INFORMATION
    // ==========================================================

    private BloodBankStatus bloodBankStatus;

    private HospitalVerificationStatus verificationStatus;

    private Boolean active;


    // ==========================================================
    // RESPONSE MESSAGE
    // ==========================================================

    private String message;
}