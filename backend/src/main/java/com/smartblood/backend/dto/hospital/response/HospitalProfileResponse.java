package com.smartblood.backend.dto.hospital.response;

import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class HospitalProfileResponse {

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
    // GPS Location Information
    // ==========================================

    private Double latitude;

    private Double longitude;


    // ==========================================
    // Hospital Facilities
    // ==========================================

    private Boolean bloodBankAvailable;

    private Boolean emergencyAvailable;

    private Boolean traumaCenter;

    private Boolean icuAvailable;

    private Boolean organDonationCenter;

    private Boolean acceptsEmergencyRequests;

    private Boolean is24x7Available;


    // ==========================================
    // Capacity Information
    // ==========================================

    private Integer totalBeds;

    private Integer icuBeds;

    private Integer bloodStorageCapacity;


    // ==========================================
    // Emergency Information
    // ==========================================

    private Integer emergencyLevel;


    // ==========================================
    // Status Information
    // ==========================================

    private HospitalStatus hospitalStatus;

    private HospitalVerificationStatus verificationStatus;

    private Boolean active;
}