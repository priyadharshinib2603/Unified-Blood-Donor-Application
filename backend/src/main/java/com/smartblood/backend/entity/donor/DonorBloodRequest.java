package com.smartblood.backend.entity.donor;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.enums.donor.DonorRequestRadius;
import com.smartblood.backend.enums.donor.DonorRequestStatus;

import jakarta.persistence.*;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(
        name = "donor_blood_requests",
        uniqueConstraints = {
                @UniqueConstraint(
                        columnNames = {
                                "blood_request_id",
                                "donor_id"
                        }
                )
        }
)
@Data
@NoArgsConstructor
@AllArgsConstructor
public class DonorBloodRequest {

    // ==========================================
    // PRIMARY KEY
    // ==========================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    // ==========================================
    // BLOOD REQUEST RELATIONSHIP
    // ==========================================
    //
    // The original blood request created
    // by the hospital.
    //
    // Example:
    //
    // BloodRequest ID = 4
    //
    // ==========================================

    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(
            name = "blood_request_id",
            nullable = false
    )
    private BloodRequest bloodRequest;


    // ==========================================
    // DONOR RELATIONSHIP
    // ==========================================
    //
    // The donor who receives the request.
    //
    // ==========================================

    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(
            name = "donor_id",
            nullable = false
    )
    private Donor donor;


    // ==========================================
    // REQUEST STATUS
    // ==========================================

    @Enumerated(EnumType.STRING)
    @Column(
            nullable = false
    )
    private DonorRequestStatus status =
            DonorRequestStatus.PENDING;


    // ==========================================
    // SEARCH RADIUS
    // ==========================================
    //
    // TEN_KM
    // or
    // THIRTY_KM
    //
    // ==========================================

    @Enumerated(EnumType.STRING)
    @Column(
            name = "radius_level",
            nullable = false
    )
    private DonorRequestRadius radiusLevel =
            DonorRequestRadius.TEN_KM;


    // ==========================================
    // ACTUAL DISTANCE
    // ==========================================
    //
    // Distance between hospital and donor
    // when the request was generated.
    //
    // Stored in kilometers.
    //
    // ==========================================

    @Column(
            name = "distance_km"
    )
    private Double distanceKm;


    // ==========================================
    // REQUEST SENT TIME
    // ==========================================

    @Column(
            name = "sent_at"
    )
    private LocalDateTime sentAt;


    // ==========================================
    // RESPONSE TIME
    // ==========================================

    @Column(
            name = "responded_at"
    )
    private LocalDateTime respondedAt;


    // ==========================================
    // RESPONSE DEADLINE
    // ==========================================
    //
    // After this time, the request can become
    // NO_RESPONSE.
    //
    // ==========================================

    @Column(
            name = "response_deadline"
    )
    private LocalDateTime responseDeadline;


    // ==========================================
    // AUDIT INFORMATION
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

        createdAt =
                LocalDateTime.now();

        updatedAt =
                LocalDateTime.now();


        if (status == null) {

            status =
                    DonorRequestStatus.PENDING;
        }


        if (radiusLevel == null) {

            radiusLevel =
                    DonorRequestRadius.TEN_KM;
        }
    }


    // ==========================================
    // LIFECYCLE - UPDATE
    // ==========================================

    @PreUpdate
    protected void onUpdate() {

        updatedAt =
                LocalDateTime.now();
    }
}