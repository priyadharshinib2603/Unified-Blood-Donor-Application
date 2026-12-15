package com.smartblood.backend.dto.admin.request;

import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminHospitalUpdateRequest {

    // ==========================================
    // Basic Hospital Information
    // ==========================================

    @NotBlank(message = "Hospital Name is required")
    private String hospitalName;

    @NotNull(message = "Hospital Type is required")
    private HospitalType hospitalType;

    private String registrationNumber;

    private String licenseNumber;


    // ==========================================
    // Contact Information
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
    // Address Information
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
    // GPS Location
    // ==========================================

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

    @Min(
            value = 0,
            message = "Total beds cannot be negative"
    )
    private Integer totalBeds;

    @Min(
            value = 0,
            message = "ICU beds cannot be negative"
    )
    private Integer icuBeds;


    // ==========================================
    // Admin Controlled Status
    // ==========================================

    private HospitalStatus hospitalStatus;

    private HospitalVerificationStatus verificationStatus;

    private Boolean active;
}