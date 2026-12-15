package com.smartblood.backend.entity.donor;

import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.hospital.Hospital;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.enums.donor.DonationStatus;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "donations")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Donation {

    // ==========================================
    // Primary Key
    // ==========================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // ==========================================
    // Donor Information
    // ==========================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "donor_id", nullable = false)
    private Donor donor;

    // ==========================================
    // Blood Bank
    // ==========================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "blood_bank_id", nullable = false)
    private BloodBank bloodBank;

    // ==========================================
    // Hospital
    // ==========================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "hospital_id")
    private Hospital hospital;

    // ==========================================
    // Blood Details
    // ==========================================

    @NotNull(message = "Blood Group is required")
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private BloodGroup bloodGroup;

    @NotNull(message = "Units Donated are required")
    @Min(value = 1)
    @Column(nullable = false)
    private Integer unitsDonated;

    @Column(nullable = false)
    private LocalDate donationDate;

    @Column(nullable = false)
    private LocalDate nextEligibleDonationDate;

    // ==========================================
    // Health Information
    // ==========================================

    @Column(nullable = false)
    private Double donorWeight;

    @Column(nullable = false)
    private Double hemoglobinLevel;

    @Column(nullable = false)
    private Boolean medicallyEligible = true;

    @Column(length = 500)
    private String remarks;
    // ==========================================
    // Donation Status
    // ==========================================

    @NotNull(message = "Donation Status is required")
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private DonationStatus donationStatus = DonationStatus.SCHEDULED;

    // ==========================================
    // AI & Analytics
    // ==========================================

    @Column(nullable = false)
    private Integer donorTotalDonations = 0;

    @Column(nullable = false)
    private Integer donorLifetimeUnits = 0;

    @DecimalMin(value = "0.0", message = "Donor Reliability Score cannot be negative")
    @DecimalMax(value = "100.0", message = "Donor Reliability Score cannot exceed 100")
    @Column(nullable = false)
    private Double donorReliabilityScore = 100.0;

    @Column(nullable = false)
    private Boolean emergencyDonation = false;

    @Column(nullable = false)
    private Boolean firstTimeDonor = false;

    // ==========================================
    // Donation Certificate
    // ==========================================

    @Column(nullable = false)
    private Boolean certificateGenerated = false;

    @Column(length = 255)
    private String certificateNumber;

    // ==========================================
    // Soft Delete
    // ==========================================

    @Column(nullable = false)
    private Boolean active = true;

    // ==========================================
    // Audit Fields
    // ==========================================

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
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

        if (donationStatus == null)
            donationStatus = DonationStatus.SCHEDULED;

        if (emergencyDonation == null)
            emergencyDonation = false;

        if (firstTimeDonor == null)
            firstTimeDonor = false;

        if (certificateGenerated == null)
            certificateGenerated = false;

        if (donorTotalDonations == null)
            donorTotalDonations = 0;

        if (donorLifetimeUnits == null)
            donorLifetimeUnits = 0;

        if (donorReliabilityScore == null)
            donorReliabilityScore = 100.0;

        if (donationDate == null)
            donationDate = LocalDate.now();

        if (nextEligibleDonationDate == null)
            nextEligibleDonationDate = donationDate.plusDays(90);
    }

    @PreUpdate
    protected void onUpdate() {

        updatedAt = LocalDateTime.now();

        if (donationDate != null) {
            nextEligibleDonationDate = donationDate.plusDays(90);
        }
    }

}