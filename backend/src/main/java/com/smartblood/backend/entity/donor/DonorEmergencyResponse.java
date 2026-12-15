package com.smartblood.backend.entity.donor;

import com.smartblood.backend.entity.bloodbank.BloodRequest;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(
        name = "donor_emergency_responses",

        uniqueConstraints = {
                @UniqueConstraint(
                        name = "uk_donor_emergency_request",
                        columnNames = {
                                "donor_id",
                                "blood_request_id"
                        }
                )
        },

        indexes = {
                @Index(
                        name = "idx_emergency_response_donor",
                        columnList = "donor_id"
                ),

                @Index(
                        name = "idx_emergency_response_request",
                        columnList = "blood_request_id"
                ),

                @Index(
                        name = "idx_emergency_response_status",
                        columnList = "response_status"
                )
        }
)
@Data
@NoArgsConstructor
@AllArgsConstructor
public class DonorEmergencyResponse {

    // ==========================================================
    // PRIMARY KEY
    // ==========================================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    // ==========================================================
    // DONOR
    // ==========================================================

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(
            name = "donor_id",
            nullable = false
    )
    private Donor donor;


    // ==========================================================
    // BLOOD REQUEST
    // ==========================================================

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(
            name = "blood_request_id",
            nullable = false
    )
    private BloodRequest bloodRequest;


    // ==========================================================
    // RESPONSE STATUS
    // ==========================================================

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(
            name = "response_status",
            nullable = false
    )
    private EmergencyResponseStatus responseStatus =
            EmergencyResponseStatus.ACCEPTED;


    // ==========================================================
    // RESPONSE TIME
    // ==========================================================

    @NotNull
    @Column(
            name = "responded_at",
            nullable = false
    )
    private LocalDateTime respondedAt;


    // ==========================================================
    // AUDIT - CREATED
    // ==========================================================

    @NotNull
    @Column(
            name = "created_at",
            nullable = false,
            updatable = false
    )
    private LocalDateTime createdAt;


    // ==========================================================
    // AUDIT - UPDATED
    // ==========================================================

    @NotNull
    @Column(
            name = "updated_at",
            nullable = false
    )
    private LocalDateTime updatedAt;


    // ==========================================================
    // PRE PERSIST
    // ==========================================================

    @PrePersist
    protected void onCreate() {

        LocalDateTime now =
                LocalDateTime.now();

        createdAt = now;

        updatedAt = now;

        if (respondedAt == null) {

            respondedAt = now;
        }

        if (responseStatus == null) {

            responseStatus =
                    EmergencyResponseStatus.ACCEPTED;
        }
    }


    // ==========================================================
    // PRE UPDATE
    // ==========================================================

    @PreUpdate
    protected void onUpdate() {

        updatedAt =
                LocalDateTime.now();
    }
}