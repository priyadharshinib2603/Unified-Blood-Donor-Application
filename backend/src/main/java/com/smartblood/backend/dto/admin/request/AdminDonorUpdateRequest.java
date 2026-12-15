package com.smartblood.backend.dto.admin.request;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminDonorUpdateRequest {

    // ==========================================
    // PERSONAL INFORMATION
    // ==========================================

    @NotBlank(message = "Full name is required")
    private String fullName;


    // ==========================================
    // CONTACT INFORMATION
    // ==========================================

    @Pattern(
            regexp = "^[0-9]{10}$",
            message = "Phone number must contain exactly 10 digits"
    )
    private String phoneNumber;


    // ==========================================
    // LOCATION INFORMATION
    // ==========================================

    @NotBlank(message = "City is required")
    private String city;

    @NotBlank(message = "District is required")
    private String district;

    @NotBlank(message = "State is required")
    private String state;

    @NotBlank(message = "Pincode is required")
    @Pattern(
            regexp = "^[0-9]{6}$",
            message = "Pincode must contain exactly 6 digits"
    )
    private String pincode;


    // ==========================================
    // MEDICAL INFORMATION
    // ==========================================

    @DecimalMin(
            value = "50.0",
            message = "Minimum weight is 50 kg"
    )
    private Double weight;

    @DecimalMin(
            value = "0.1",
            message = "Hemoglobin level must be greater than 0"
    )
    private Double hemoglobinLevel;


    // ==========================================
    // DONOR AVAILABILITY
    // ==========================================

    private Boolean available;


    // ==========================================
    // LOCATION COORDINATES
    // ==========================================

    private Double latitude;

    private Double longitude;
}