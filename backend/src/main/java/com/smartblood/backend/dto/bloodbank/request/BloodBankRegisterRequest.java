package com.smartblood.backend.dto.bloodbank.request;

import com.smartblood.backend.enums.bloodbank.BloodBankType;

import jakarta.validation.constraints.*;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


/**
 * ==========================================================
 * BLOOD BANK REGISTER REQUEST
 * ==========================================================
 *
 * Request DTO used when registering a new Blood Bank.
 *
 * Responsibilities:
 *
 * 1. Validate Blood Bank information
 * 2. Validate contact information
 * 3. Validate address and GPS location
 * 4. Validate facilities
 * 5. Validate storage capacity
 * 6. Validate authentication information
 *
 * ==========================================================
 */

@Data
@NoArgsConstructor
@AllArgsConstructor
public class BloodBankRegisterRequest {


    // ==========================================================
    // BASIC BLOOD BANK INFORMATION
    // ==========================================================

    @NotBlank(message = "Blood Bank Name is required")
    private String bloodBankName;


    @NotNull(message = "Blood Bank Type is required")
    private BloodBankType bloodBankType;


    // Registration Number is OPTIONAL
    private String registrationNumber;


    @NotBlank(message = "License Number is required")
    private String licenseNumber;


    // ==========================================================
    // CONTACT INFORMATION
    // ==========================================================

    @NotBlank(message = "Email is required")
    @Email(message = "Enter a valid email address")
    private String email;


    @NotBlank(message = "Phone Number is required")
    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid 10-digit mobile number"
    )
    private String phoneNumber;


    // Optional emergency contact
    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid emergency contact number"
    )
    private String emergencyContact;


    // ==========================================================
    // ADDRESS INFORMATION
    // ==========================================================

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


    // ==========================================================
    // GPS LOCATION INFORMATION
    // ==========================================================

    @NotNull(message = "Latitude is required")
    @DecimalMin(
            value = "-90.0",
            message = "Latitude must be greater than or equal to -90"
    )
    @DecimalMax(
            value = "90.0",
            message = "Latitude must be less than or equal to 90"
    )
    private Double latitude;


    @NotNull(message = "Longitude is required")
    @DecimalMin(
            value = "-180.0",
            message = "Longitude must be greater than or equal to -180"
    )
    @DecimalMax(
            value = "180.0",
            message = "Longitude must be less than or equal to 180"
    )
    private Double longitude;


    // ==========================================================
    // BLOOD BANK FACILITIES
    // ==========================================================

    /**
     * Whether the Blood Bank can separate blood components.
     *
     * Default: true
     */
    private Boolean componentSeparationAvailable = true;


    /**
     * Whether emergency blood services are available.
     *
     * Default: true
     */
    private Boolean emergencyServiceAvailable = true;


    /**
     * Whether storage facility is available.
     *
     * Default: true
     */
    private Boolean storageFacilityAvailable = true;


    /**
     * Whether the Blood Bank operates 24x7.
     *
     * Default: true
     */
    private Boolean is24x7Available = true;


    // ==========================================================
    // EMERGENCY INFORMATION
    // ==========================================================

    @Min(
            value = 1,
            message = "Emergency level must be between 1 and 5"
    )
    @Max(
            value = 5,
            message = "Emergency level must be between 1 and 5"
    )
    private Integer emergencyLevel = 1;


    // ==========================================================
    // STORAGE INFORMATION
    // ==========================================================

    @Min(
            value = 0,
            message = "Total storage capacity cannot be negative"
    )
    private Integer totalStorageCapacity = 0;


    // ==========================================================
    // AUTHENTICATION INFORMATION
    // ==========================================================

    @NotBlank(message = "Password is required")
    @Size(
            min = 8,
            message = "Password must be at least 8 characters"
    )
    private String password;


    @NotBlank(message = "Confirm Password is required")
    private String confirmPassword;
}