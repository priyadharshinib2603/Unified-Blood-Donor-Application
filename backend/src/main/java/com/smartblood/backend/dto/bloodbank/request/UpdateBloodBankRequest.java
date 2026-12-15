package com.smartblood.backend.dto.bloodbank.request;

import com.smartblood.backend.enums.bloodbank.BloodBankType;

import jakarta.validation.constraints.DecimalMax;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


/**
 * ==========================================================
 * UPDATE BLOOD BANK REQUEST
 * ==========================================================
 *
 * Request DTO used for updating an existing Blood Bank
 * profile.
 *
 * All fields are optional because this DTO supports
 * partial profile updates.
 *
 * ==========================================================
 */

@Data
@NoArgsConstructor
@AllArgsConstructor
public class UpdateBloodBankRequest {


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

    @Email(
            message = "Enter a valid email address"
    )
    private String email;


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


    // ==========================================================
    // ADDRESS INFORMATION
    // ==========================================================

    private String address;

    private String district;

    private String city;

    private String state;


    @Pattern(
            regexp = "^[1-9][0-9]{5}$",
            message = "Enter a valid 6-digit pincode"
    )
    private String pincode;


    // ==========================================================
    // GPS LOCATION INFORMATION
    // ==========================================================

    @DecimalMin(
            value = "-90.0",
            message = "Latitude must be greater than or equal to -90"
    )
    @DecimalMax(
            value = "90.0",
            message = "Latitude must be less than or equal to 90"
    )
    private Double latitude;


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

    private Boolean componentSeparationAvailable;

    private Boolean emergencyServiceAvailable;

    private Boolean storageFacilityAvailable;

    private Boolean is24x7Available;


    // ==========================================================
    // EMERGENCY LEVEL
    // ==========================================================

    @Min(
            value = 1,
            message = "Emergency level must be between 1 and 5"
    )
    @Max(
            value = 5,
            message = "Emergency level must be between 1 and 5"
    )
    private Integer emergencyLevel;


    // ==========================================================
    // STORAGE INFORMATION
    // ==========================================================

    @Min(
            value = 0,
            message = "Total storage capacity cannot be negative"
    )
    private Integer totalStorageCapacity;


    @Min(
            value = 0,
            message = "Available storage capacity cannot be negative"
    )
    private Integer availableStorageCapacity;


    @Min(
            value = 0,
            message = "Low stock alerts cannot be negative"
    )
    private Integer lowStockAlerts;


    // ==========================================================
    // INVENTORY / REQUEST STATISTICS
    // ==========================================================

    @Min(
            value = 0,
            message = "Total blood requests served cannot be negative"
    )
    private Integer totalBloodRequestsServed;


    @Min(
            value = 0,
            message = "Successful fulfillments cannot be negative"
    )
    private Integer successfulFulfillments;


    @Min(
            value = 0,
            message = "Emergency requests handled cannot be negative"
    )
    private Integer emergencyRequestsHandled;


    @Min(
            value = 0,
            message = "Average units supplied per day cannot be negative"
    )
    private Integer averageUnitsSuppliedPerDay;


    // ==========================================================
    // AI / RATING INFORMATION
    // ==========================================================

    @DecimalMin(
            value = "0.0",
            message = "AI Priority Score cannot be negative"
    )
    @DecimalMax(
            value = "100.0",
            message = "AI Priority Score cannot exceed 100"
    )
    private Double aiPriorityScore;


    @DecimalMin(
            value = "0.0",
            message = "Blood Bank Rating cannot be negative"
    )
    @DecimalMax(
            value = "5.0",
            message = "Blood Bank Rating cannot exceed 5"
    )
    private Double bloodBankRating;


    // ==========================================================
    // PASSWORD
    // ==========================================================
    //
    // Password is optional during profile update.
    // If provided, it must contain at least 8 characters.
    //
    // ==========================================================

    @Size(
            min = 8,
            message = "Password must be at least 8 characters"
    )
    private String password;


    @Size(
            min = 8,
            message = "Confirm Password must be at least 8 characters"
    )
    private String confirmPassword;
}