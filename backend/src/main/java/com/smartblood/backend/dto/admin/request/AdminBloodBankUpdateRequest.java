package com.smartblood.backend.dto.admin.request;

import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminBloodBankUpdateRequest {

    // ==========================================
    // BASIC INFORMATION
    // ==========================================

    @NotBlank(message = "Blood Bank Name is required")
    private String bloodBankName;

    @NotNull(message = "Blood Bank Type is required")
    private BloodBankType bloodBankType;

    private String registrationNumber;

    @NotBlank(message = "License Number is required")
    private String licenseNumber;


    // ==========================================
    // CONTACT INFORMATION
    // ==========================================

    @NotBlank(message = "Email is required")
    @Email(message = "Enter a valid email address")
    private String email;

    @NotBlank(message = "Phone Number is required")
    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid 10-digit mobile number"
    )
    private String phoneNumber;

    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid emergency contact number"
    )
    private String emergencyContact;


    // ==========================================
    // ADDRESS INFORMATION
    // ==========================================

    @NotBlank(message = "Address is required")
    private String address;

    @NotBlank(message = "District is required")
    private String district;

    @NotBlank(message = "City is required")
    private String city;

    @NotBlank(message = "State is required")
    private String state;

    @NotBlank(message = "Pincode is required")
    @Pattern(
            regexp = "^[1-9][0-9]{5}$",
            message = "Enter a valid 6-digit pincode"
    )
    private String pincode;


    // ==========================================
    // GPS LOCATION
    // ==========================================

    @NotNull(message = "Latitude is required")
    @Min(
            value = -90,
            message = "Latitude must be between -90 and 90"
    )
    @Max(
            value = 90,
            message = "Latitude must be between -90 and 90"
    )
    private Double latitude;

    @NotNull(message = "Longitude is required")
    @Min(
            value = -180,
            message = "Longitude must be between -180 and 180"
    )
    @Max(
            value = 180,
            message = "Longitude must be between -180 and 180"
    )
    private Double longitude;


    // ==========================================
    // FACILITIES
    // ==========================================

    private Boolean componentSeparationAvailable;

    private Boolean emergencyServiceAvailable;

    private Boolean storageFacilityAvailable;

    private Boolean is24x7Available;

    @Min(
            value = 1,
            message = "Emergency level must be between 1 and 5"
    )
    @Max(
            value = 5,
            message = "Emergency level must be between 1 and 5"
    )
    private Integer emergencyLevel;


    // ==========================================
    // ADMIN CONTROLLED STATUS
    // ==========================================

    private BloodBankStatus bloodBankStatus;

    private HospitalVerificationStatus verificationStatus;

    private Boolean active;
}
