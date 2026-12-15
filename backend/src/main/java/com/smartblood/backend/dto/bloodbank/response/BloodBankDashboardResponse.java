package com.smartblood.backend.dto.bloodbank.response;

import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


/**
 * ==========================================================
 * BLOOD BANK DASHBOARD RESPONSE
 * ==========================================================
 *
 * Response DTO used to display Blood Bank dashboard
 * information.
 *
 * This DTO provides:
 *
 * 1. Basic Blood Bank information
 * 2. Location information
 * 3. Facility availability
 * 4. Storage information
 * 5. Blood request statistics
 * 6. AI / rating information
 * 7. Verification and operational status
 *
 * ==========================================================
 */

@Data
@NoArgsConstructor
@AllArgsConstructor
public class BloodBankDashboardResponse {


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
    // LOCATION INFORMATION
    // ==========================================================

    private String address;

    private String district;

    private String city;

    private String state;

    private String pincode;

    private Double latitude;

    private Double longitude;


    // ==========================================================
    // ASSOCIATED HOSPITAL
    // ==========================================================

    private Long hospitalId;

    private String hospitalName;


    // ==========================================================
    // BLOOD BANK FACILITIES
    // ==========================================================

    private Boolean componentSeparationAvailable;

    private Boolean emergencyServiceAvailable;

    private Boolean storageFacilityAvailable;

    private Boolean is24x7Available;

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