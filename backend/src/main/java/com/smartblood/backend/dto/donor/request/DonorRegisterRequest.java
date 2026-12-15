package com.smartblood.backend.dto.donor.request;

import com.smartblood.backend.enums.donor.BloodGroup;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class DonorRegisterRequest {

    // ==========================
    // Personal Information
    // ==========================

    @NotBlank(message = "Full name is required")
    private String fullName;

    @NotBlank(message = "Email is required")
    @Email(message = "Invalid email format")
    private String email;

    @NotBlank(message = "Phone number is required")
    @Pattern(
            regexp = "^[0-9]{10}$",
            message = "Phone number must contain exactly 10 digits"
    )
    private String phoneNumber;

    @NotBlank(message = "Gender is required")
    private String gender;

    @NotNull(message = "Blood group is required")
    private BloodGroup bloodGroup;

    @NotNull(message = "Date of birth is required")
    private LocalDate dateOfBirth;

    // ==========================
    // Donor Information
    // ==========================

    @NotNull(message = "Weight is required")
    @DecimalMin(
            value = "50.0",
            message = "Minimum weight is 50 kg"
    )
    private Double weight;

    private LocalDate lastDonationDate;

    private Boolean available = true;

    // ==========================
    // Address Information
    // ==========================

    @NotBlank(message = "State is required")
    private String state;

    @NotBlank(message = "District is required")
    private String district;

    @NotBlank(message = "City is required")
    private String city;

    @NotBlank(message = "Pincode is required")
    @Pattern(
            regexp = "^[0-9]{6}$",
            message = "Invalid pincode"
    )
    private String pincode;

    // ==========================
    // GPS
    // ==========================

    @NotNull(message = "Latitude is required")
    private Double latitude;

    @NotNull(message = "Longitude is required")
    private Double longitude;

    // ==========================
    // Authentication
    // ==========================

    @NotBlank(message = "Password is required")
    @Size(
            min = 8,
            message = "Password must contain at least 8 characters"
    )
    private String password;

    @NotBlank(message = "Confirm password is required")
    private String confirmPassword;
}