package com.smartblood.backend.entity.donor;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.smartblood.backend.entity.User;
import com.smartblood.backend.enums.donor.BloodGroup;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "donors")
public class Donor {

    // ==========================
    // Primary Key
    // ==========================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // ==========================
    // Authentication Reference
    // ==========================

    /*
     * User information should not be returned
     * when a Donor entity is converted to JSON.
     *
     * This also prevents Hibernate LazyInitializationException
     * when Jackson tries to serialize the User relationship.
     */
    @JsonIgnore
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(
            name = "user_id",
            nullable = false,
            unique = true
    )
    private User user;

    // ==========================
    // Personal Information
    // ==========================

    @NotBlank(message = "Full name is required")
    @Column(nullable = false)
    private String fullName;

    @NotNull(message = "Age is required")
    @Min(value = 18, message = "Minimum age is 18")
    @Max(value = 65, message = "Maximum age is 65")
    @Column(nullable = false)
    private Integer age;

    @NotBlank(message = "Gender is required")
    @Column(nullable = false)
    private String gender;

    @NotNull(message = "Blood group is required")
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private BloodGroup bloodGroup;

    @NotBlank(message = "Phone number is required")
    @Pattern(
            regexp = "^[0-9]{10}$",
            message = "Phone number must contain exactly 10 digits"
    )
    @Column(nullable = false, unique = true)
    private String phoneNumber;

    @Column(nullable = false, unique = true)
    private String email;

    @NotBlank(message = "City is required")
    @Column(nullable = false)
    private String city;

    // ==========================
    // Medical Information
    // ==========================

    @NotNull(message = "Weight is required")
    @DecimalMin(
            value = "50.0",
            message = "Minimum weight is 50 kg"
    )
    @Column(nullable = false)
    private Double weight;

    private Double hemoglobinLevel;

    private LocalDate lastDonationDate;

    private Boolean pregnant = false;

    private Boolean breastfeeding = false;

    private Boolean recentTattoo = false;

    private Boolean recentIllness = false;

    private Boolean recentTravel = false;

    private Boolean hivPositive = false;

    private Boolean drugUsage = false;

    @Column(nullable = false)
    private String state;

    @Column(nullable = false)
    private String district;

    @Column(nullable = false)
    private String pincode;

    @Column(nullable = false)
    private LocalDate dateOfBirth;

    // ==========================
    // Location Information
    // ==========================

    private Double latitude;

    private Double longitude;

    // ==========================
    // Eligibility
    // ==========================

    @Column(nullable = false)
    private Boolean eligible = true;

    private String eligibilityReason;

    @Column(nullable = false)
    private Boolean available = true;

    @Column(nullable = false)
    private Boolean active = true;

    // ==========================
    // AI Intelligence Fields
    // ==========================

    /**
     * Overall donor reliability score (0 - 100)
     * Calculated automatically by AI.
     */
    @Column(nullable = false)
    private Double reliabilityScore = 100.0;

    /**
     * Percentage of requests accepted by donor.
     */
    @Column(nullable = false)
    private Double responseRate = 100.0;

    /**
     * Average response time in minutes.
     */
    @Column(nullable = false)
    private Double averageResponseTime = 0.0;

    /**
     * Total successful donations completed.
     */
    @Column(nullable = false)
    private Integer successfulDonations = 0;

    /**
     * Total donations made by donor.
     */
    @Column(nullable = false)
    private Integer totalDonations = 0;

    /**
     * Number of accepted blood requests.
     */
    @Column(nullable = false)
    private Integer totalRequestsAccepted = 0;

    /**
     * Number of rejected/ignored blood requests.
     */
    @Column(nullable = false)
    private Integer totalRequestsRejected = 0;

    /**
     * Number of cancelled donations.
     */
    @Column(nullable = false)
    private Integer cancelledRequests = 0;

    /**
     * Number of emergency requests responded to.
     */
    @Column(nullable = false)
    private Integer emergencyResponses = 0;

    /**
     * Last time donor was active in the application.
     */
    private LocalDateTime lastActive;

    /**
     * Total application logins.
     */
    @Column(nullable = false)
    private Integer totalLogins = 0;

    /**
     * Whether AI can include donor in recommendations.
     */
    @Column(nullable = false)
    private Boolean aiEnabled = true;

    // ==========================
    // Audit Fields
    // ==========================

    @Column(nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(nullable = false)
    private LocalDateTime updatedAt;

    // ==========================
    // Lifecycle Methods
    // ==========================

    @PrePersist
    protected void onCreate() {

        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();

        if (lastActive == null)
            lastActive = LocalDateTime.now();

        if (eligible == null)
            eligible = true;

        if (available == null)
            available = true;

        if (active == null)
            active = true;

        if (pregnant == null)
            pregnant = false;

        if (breastfeeding == null)
            breastfeeding = false;

        if (recentTattoo == null)
            recentTattoo = false;

        if (recentIllness == null)
            recentIllness = false;

        if (recentTravel == null)
            recentTravel = false;

        if (hivPositive == null)
            hivPositive = false;

        if (drugUsage == null)
            drugUsage = false;

        if (reliabilityScore == null)
            reliabilityScore = 100.0;

        if (responseRate == null)
            responseRate = 100.0;

        if (averageResponseTime == null)
            averageResponseTime = 0.0;

        if (successfulDonations == null)
            successfulDonations = 0;

        if (totalDonations == null)
            totalDonations = 0;

        if (totalRequestsAccepted == null)
            totalRequestsAccepted = 0;

        if (totalRequestsRejected == null)
            totalRequestsRejected = 0;

        if (cancelledRequests == null)
            cancelledRequests = 0;

        if (emergencyResponses == null)
            emergencyResponses = 0;

        if (totalLogins == null)
            totalLogins = 0;

        if (aiEnabled == null)
            aiEnabled = true;
    }

    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
}