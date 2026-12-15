package com.smartblood.backend.entity.bloodbank;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.smartblood.backend.entity.User;
import com.smartblood.backend.entity.hospital.Hospital;
import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "blood_banks")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class BloodBank {

    // ==========================================
    // PRIMARY KEY
    // ==========================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    // ==========================================
    // AUTHENTICATION REFERENCE
    // ==========================================

    @JsonIgnore
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(
            name = "user_id",
            nullable = false,
            unique = true
    )
    private User user;


    // ==========================================
    // BASIC INFORMATION
    // ==========================================

    @NotBlank(message = "Blood Bank Name is required")
    @Column(
            name = "blood_bank_name",
            nullable = false
    )
    private String bloodBankName;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private BloodBankStatus status = BloodBankStatus.ACTIVE;
    @NotNull(message = "Blood Bank Type is required")
    @Enumerated(EnumType.STRING)
    @Column(
            name = "blood_bank_type",
            nullable = false
    )
    private BloodBankType bloodBankType;


    // Registration Number is OPTIONAL
    @Column(
            name = "registration_number",
            unique = true
    )
    private String registrationNumber;


    @NotBlank(message = "License Number is required")
    @Column(
            name = "license_number",
            nullable = false,
            unique = true
    )
    private String licenseNumber;


    // ==========================================
    // CONTACT INFORMATION
    // ==========================================

    @NotBlank(message = "Email is required")
    @Email(message = "Enter a valid email address")
    @Column(
            nullable = false,
            unique = true
    )
    private String email;


    @NotBlank(message = "Phone Number is required")
    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid 10-digit mobile number"
    )
    @Column(
            name = "phone_number",
            nullable = false,
            unique = true
    )
    private String phoneNumber;


    // Optional
    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid emergency contact number"
    )
    @Column(name = "emergency_contact")
    private String emergencyContact;


    // ==========================================
    // ADDRESS INFORMATION
    // ==========================================

    @NotBlank(message = "Address is required")
    @Column(nullable = false)
    private String address;


    @NotBlank(message = "District is required")
    @Column(nullable = false)
    private String district;


    @NotBlank(message = "City is required")
    @Column(nullable = false)
    private String city;


    @NotBlank(message = "State is required")
    @Column(nullable = false)
    private String state;


    @NotBlank(message = "Pincode is required")
    @Pattern(
            regexp = "^[1-9][0-9]{5}$",
            message = "Enter a valid 6-digit pincode"
    )
    @Column(nullable = false)
    private String pincode;


    // ==========================================
    // LOCATION INFORMATION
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
    @Column(nullable = false)
    private Double latitude;


    @NotNull(message = "Longitude is required")
    @DecimalMin(
            value = "-180.0",
            message = "Longitude must be less than or equal to -180"
    )
    @DecimalMax(
            value = "180.0",
            message = "Longitude must be less than or equal to 180"
    )
    @Column(nullable = false)
    private Double longitude;


    // ==========================================
    // ASSOCIATED HOSPITAL
    // ==========================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "hospital_id")
    @JsonIgnore
    private Hospital hospital;


    // ==========================================
    // BLOOD BANK FACILITIES
    // ==========================================

    @Column(nullable = false)
    private Boolean componentSeparationAvailable = true;


    // Optional during registration
    @Column(nullable = false)
    private Boolean emergencyServiceAvailable = true;


    // Kept for existing system compatibility.
    // Storage capacity is the actual capacity information.
    @Column(nullable = false)
    private Boolean storageFacilityAvailable = true;


    // Optional during registration
    @Column(nullable = false)
    private Boolean is24x7Available = true;


    // Optional during registration
    @Min(
            value = 1,
            message = "Emergency level must be between 1 and 5"
    )
    @Max(
            value = 5,
            message = "Emergency level must be between 1 and 5"
    )
    @Column(nullable = false)
    private Integer emergencyLevel = 1;


    // ==========================================
    // STORAGE INFORMATION
    // ==========================================

    @Min(
            value = 0,
            message = "Total storage capacity cannot be negative"
    )
    @Column(nullable = false)
    private Integer totalStorageCapacity = 0;


    @Min(
            value = 0,
            message = "Available storage capacity cannot be negative"
    )
    @Column(nullable = false)
    private Integer availableStorageCapacity = 0;


    @Min(
            value = 0,
            message = "Low stock alerts cannot be negative"
    )
    @Column(nullable = false)
    private Integer lowStockAlerts = 0;


    // ==========================================
    // INVENTORY STATISTICS
    // ==========================================

    @Min(
            value = 0,
            message = "Total blood requests served cannot be negative"
    )
    @Column(nullable = false)
    private Integer totalBloodRequestsServed = 0;


    @Min(
            value = 0,
            message = "Successful fulfillments cannot be negative"
    )
    @Column(nullable = false)
    private Integer successfulFulfillments = 0;


    @Min(
            value = 0,
            message = "Emergency requests handled cannot be negative"
    )
    @Column(nullable = false)
    private Integer emergencyRequestsHandled = 0;


    @Min(
            value = 0,
            message = "Average units supplied per day cannot be negative"
    )
    @Column(nullable = false)
    private Integer averageUnitsSuppliedPerDay = 0;


    // ==========================================
    // AI STATISTICS
    // ==========================================

    @DecimalMin(
            value = "0.0",
            message = "AI Priority Score cannot be negative"
    )
    @DecimalMax(
            value = "100.0",
            message = "AI Priority Score cannot exceed 100"
    )
    @Column(nullable = false)
    private Double aiPriorityScore = 0.0;


    @DecimalMin(
            value = "0.0",
            message = "Blood Bank Rating cannot be negative"
    )
    @DecimalMax(
            value = "5.0",
            message = "Blood Bank Rating cannot exceed 5"
    )
    @Column(nullable = false)
    private Double bloodBankRating = 0.0;


    // ==========================================
    // STATUS INFORMATION
    // ==========================================

    @Enumerated(EnumType.STRING)
    @Column(
            name = "blood_bank_status",
            nullable = false
    )
    private BloodBankStatus bloodBankStatus =
            BloodBankStatus.ACTIVE;


    @Enumerated(EnumType.STRING)
    @Column(
            name = "verification_status",
            nullable = false
    )
    private HospitalVerificationStatus verificationStatus =
            HospitalVerificationStatus.PENDING;


    // ==========================================
    // SOFT DELETE
    // ==========================================

    @Column(nullable = false)
    private Boolean active = true;


    // ==========================================
    // AUDIT FIELDS
    // ==========================================

    @Column(
            name = "created_at",
            nullable = false,
            updatable = false
    )
    private LocalDateTime createdAt;


    @Column(
            name = "updated_at",
            nullable = false
    )
    private LocalDateTime updatedAt;


    // ==========================================
    // LIFECYCLE - CREATE
    // ==========================================

    @PrePersist
    protected void onCreate() {

        LocalDateTime now = LocalDateTime.now();

        createdAt = now;
        updatedAt = now;


        if (active == null)
            active = true;


        if (bloodBankStatus == null)
            bloodBankStatus = BloodBankStatus.ACTIVE;


        if (verificationStatus == null)
            verificationStatus =
                    HospitalVerificationStatus.PENDING;


        if (componentSeparationAvailable == null)
            componentSeparationAvailable = true;


        if (emergencyServiceAvailable == null)
            emergencyServiceAvailable = true;


        if (storageFacilityAvailable == null)
            storageFacilityAvailable = true;


        if (is24x7Available == null)
            is24x7Available = true;


        if (emergencyLevel == null)
            emergencyLevel = 1;


        if (totalStorageCapacity == null)
            totalStorageCapacity = 0;


        if (availableStorageCapacity == null)
            availableStorageCapacity = 0;


        if (lowStockAlerts == null)
            lowStockAlerts = 0;


        if (totalBloodRequestsServed == null)
            totalBloodRequestsServed = 0;


        if (successfulFulfillments == null)
            successfulFulfillments = 0;


        if (emergencyRequestsHandled == null)
            emergencyRequestsHandled = 0;


        if (averageUnitsSuppliedPerDay == null)
            averageUnitsSuppliedPerDay = 0;


        if (aiPriorityScore == null)
            aiPriorityScore = 0.0;


        if (bloodBankRating == null)
            bloodBankRating = 0.0;
    }


    // ==========================================
    // LIFECYCLE - UPDATE
    // ==========================================

    @PreUpdate
    protected void onUpdate() {

        updatedAt = LocalDateTime.now();
    }
}
