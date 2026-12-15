package com.smartblood.backend.entity.hospital;

import com.smartblood.backend.entity.User;
import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import com.fasterxml.jackson.annotation.JsonIgnore;
import java.time.LocalDateTime;

@Entity
@Table(name = "hospitals")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Hospital {

    // ==========================================
    // Primary Key
    // ==========================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    // ==========================================
// User Relationship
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
    // Basic Hospital Information
    // ==========================================

    @NotBlank(message = "Hospital Name is required")
    @Column(
            name = "hospital_name",
            nullable = false
    )
    private String hospitalName;

    @NotNull(message = "Hospital Type is required")
    @Enumerated(EnumType.STRING)
    @Column(
            name = "hospital_type",
            nullable = false
    )
    private HospitalType hospitalType;

    @Column(name = "license_number")
    private String licenseNumber;


    // ==========================================
    // Contact Information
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

    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid emergency contact number"
    )
    @Column(name = "emergency_contact")
    private String emergencyContact;


    // ==========================================
    // Address Information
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
    // GPS Location Information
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
            message = "Longitude must be greater than or equal to -180"
    )
    @DecimalMax(
            value = "180.0",
            message = "Longitude must be less than or equal to 180"
    )
    @Column(nullable = false)
    private Double longitude;


    // ==========================================
    // Hospital Facilities
    // ==========================================

    @Column(nullable = false)
    private Boolean traumaCenter = false;

    @Column(nullable = false)
    private Boolean icuAvailable = false;

    @Column(nullable = false)
    private Boolean organDonationCenter = false;

    @Column(nullable = false)
    private Boolean acceptsEmergencyRequests = true;

    @Column(nullable = false)
    private Boolean is24x7Available = true;


    // ==========================================
    // Capacity Information
    // ==========================================

    @Min(
            value = 0,
            message = "Total beds cannot be negative"
    )
    @Column(nullable = false)
    private Integer totalBeds = 0;

    @Min(
            value = 0,
            message = "ICU beds cannot be negative"
    )
    @Column(nullable = false)
    private Integer icuBeds = 0;


    // ==========================================
    // AI Statistics
    // ==========================================

    @Column(nullable = false)
    private Integer totalBloodRequests = 0;

    @Column(nullable = false)
    private Integer successfulMatches = 0;

    @Column(nullable = false)
    private Double averageResponseTimeMinutes = 0.0;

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
            message = "Hospital Rating cannot be negative"
    )
    @DecimalMax(
            value = "5.0",
            message = "Hospital Rating cannot exceed 5"
    )
    @Column(nullable = false)
    private Double hospitalRating = 0.0;


    // ==========================================
    // Status Information
    // ==========================================

    @Enumerated(EnumType.STRING)
    @Column(
            name = "hospital_status",
            nullable = false
    )
    private HospitalStatus hospitalStatus =
            HospitalStatus.ACTIVE;

    @Enumerated(EnumType.STRING)
    @Column(
            name = "verification_status",
            nullable = false
    )
    private HospitalVerificationStatus verificationStatus =
            HospitalVerificationStatus.PENDING;


    // ==========================================
    // Soft Delete
    // ==========================================

    @Column(nullable = false)
    private Boolean active = true;


    // ==========================================
    // Audit Fields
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
    // Lifecycle Methods
    // ==========================================

    @PrePersist
    protected void onCreate() {

        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();

        if (active == null)
            active = true;

        if (hospitalStatus == null)
            hospitalStatus = HospitalStatus.ACTIVE;

        if (verificationStatus == null)
            verificationStatus =
                    HospitalVerificationStatus.PENDING;

        if (traumaCenter == null)
            traumaCenter = false;

        if (icuAvailable == null)
            icuAvailable = false;

        if (organDonationCenter == null)
            organDonationCenter = false;

        if (acceptsEmergencyRequests == null)
            acceptsEmergencyRequests = true;

        if (is24x7Available == null)
            is24x7Available = true;

        if (totalBeds == null)
            totalBeds = 0;

        if (icuBeds == null)
            icuBeds = 0;

        if (totalBloodRequests == null)
            totalBloodRequests = 0;

        if (successfulMatches == null)
            successfulMatches = 0;

        if (averageResponseTimeMinutes == null)
            averageResponseTimeMinutes = 0.0;

        if (aiPriorityScore == null)
            aiPriorityScore = 0.0;

        if (hospitalRating == null)
            hospitalRating = 0.0;
    }


    @PreUpdate
    protected void onUpdate() {

        updatedAt = LocalDateTime.now();
    }
}