package com.smartblood.backend.entity.bloodbank;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.smartblood.backend.entity.hospital.Hospital;
import com.smartblood.backend.enums.PatientCondition;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.enums.common.UrgencyLevel;
import com.smartblood.backend.enums.donor.BloodGroup;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(
        name = "blood_requests",
        indexes = {

                @Index(
                        name = "idx_blood_request_status",
                        columnList = "status"
                ),

                @Index(
                        name = "idx_blood_request_blood_group",
                        columnList = "blood_group"
                ),

                @Index(
                        name = "idx_blood_request_hospital",
                        columnList = "hospital_id"
                ),

                @Index(
                        name = "idx_blood_request_required_date",
                        columnList = "required_date"
                ),

                @Index(
                        name = "idx_blood_request_active",
                        columnList = "active"
                ),

                @Index(
                        name = "idx_blood_request_required_before",
                        columnList = "required_before"
                )
        }
)
@Data
@NoArgsConstructor
@AllArgsConstructor
public class BloodRequest {

    // ==========================================================
    // PRIMARY KEY
    // ==========================================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    // ==========================================================
    // HOSPITAL RELATIONSHIP
    // ==========================================================

    /*
     * Hospital that created the blood request.
     *
     * Every blood request must belong to a hospital.
     */

    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(
            name = "hospital_id",
            nullable = false
    )
    private Hospital hospital;


    // ==========================================================
    // BLOOD BANK FULFILLMENT
    // ==========================================================

    /*
     * Blood Bank that accepted / fulfilled the request.
     *
     * NULL while the request is waiting for fulfillment.
     */

    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(
            name = "fulfilled_by_blood_bank_id"
    )
    private BloodBank fulfilledByBloodBank;


    /*
     * Number of units currently reserved by the Blood Bank.
     */

    @NotNull
    @Min(
            value = 0,
            message = "Reserved units cannot be negative"
    )
    @Column(
            name = "reserved_units",
            nullable = false
    )
    private Integer reservedUnits = 0;


    // ==========================================================
    // PATIENT INFORMATION
    // ==========================================================

    /*
     * Name of the patient for whom blood is required.
     */

    @NotBlank(
            message = "Patient Name is required"
    )
    @Column(
            name = "patient_name",
            nullable = false
    )
    private String patientName;


    /*
     * Age of the patient.
     */

    @NotNull(
            message = "Patient Age is required"
    )
    @Min(
            value = 1,
            message = "Patient Age must be greater than 0"
    )
    @Max(
            value = 120,
            message = "Patient Age must not exceed 120"
    )
    @Column(
            name = "patient_age",
            nullable = false
    )
    private Integer patientAge;


    /*
     * Patient contact mobile number.
     */

    @NotBlank(
            message = "Patient Contact Mobile is required"
    )
    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid 10-digit patient mobile number"
    )
    @Column(
            name = "patient_contact_mobile",
            nullable = false
    )
    private String patientContactMobile;


    // ==========================================================
    // BLOOD REQUIREMENT
    // ==========================================================

    @NotNull(
            message = "Blood Group is required"
    )
    @Enumerated(EnumType.STRING)
    @Column(
            name = "blood_group",
            nullable = false
    )
    private BloodGroup bloodGroup;


    @NotNull(
            message = "Units Required is required"
    )
    @Min(
            value = 1,
            message = "Units Required must be at least 1"
    )
    @Column(
            name = "units_required",
            nullable = false
    )
    private Integer unitsRequired;


    @NotBlank(
            message = "Reason is required"
    )
    @Column(
            name = "reason",
            nullable = false,
            columnDefinition = "TEXT"
    )
    private String reason;


    @NotNull(
            message = "Required Date is required"
    )
    @FutureOrPresent(
            message = "Required Date cannot be in the past"
    )
    @Column(
            name = "required_date",
            nullable = false
    )
    private LocalDate requiredDate;


    // ==========================================================
    // URGENCY INFORMATION
    // ==========================================================

    @NotNull(
            message = "Patient Condition is required"
    )
    @Enumerated(EnumType.STRING)
    @Column(
            name = "patient_condition",
            nullable = false
    )
    private PatientCondition patientCondition;


    @NotNull(
            message = "Urgency Level is required"
    )
    @Enumerated(EnumType.STRING)
    @Column(
            name = "urgency_level",
            nullable = false
    )
    private UrgencyLevel urgencyLevel;


    /*
     * Optional deadline for fulfilling the request.
     */

    @Column(
            name = "required_before"
    )
    private LocalDateTime requiredBefore;


    // ==========================================================
    // REQUEST CONTACT INFORMATION
    // ==========================================================

    @NotBlank(
            message = "Contact Person Name is required"
    )
    @Column(
            name = "contact_person_name",
            nullable = false
    )
    private String contactPersonName;


    @NotBlank(
            message = "Contact Person Mobile is required"
    )
    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid 10-digit mobile number"
    )
    @Column(
            name = "contact_person_mobile",
            nullable = false
    )
    private String contactPersonMobile;


    // ==========================================================
    // REQUEST STATUS
    // ==========================================================

    /*
     * Request lifecycle:
     *
     * PENDING
     *     ↓
     * APPROVED
     *     ↓
     * DONOR_ASSIGNED
     *     ↓
     * FULFILLED
     *     ↓
     * COMPLETED
     *
     * Other possible states:
     *
     * REJECTED
     * CANCELLED
     * EXPIRED
     */

    @NotNull(
            message = "Request Status is required"
    )
    @Enumerated(EnumType.STRING)
    @Column(
            name = "status",
            nullable = false
    )
    private RequestStatus status = RequestStatus.PENDING;


    // ==========================================================
    // AI / SMART MATCHING INFORMATION
    // ==========================================================

    /*
     * AI generated priority score.
     *
     * Range:
     * 0 - 100
     */

    @NotNull
    @DecimalMin(
            value = "0.0",
            message = "AI Priority Score cannot be negative"
    )
    @DecimalMax(
            value = "100.0",
            message = "AI Priority Score cannot exceed 100"
    )
    @Column(
            name = "ai_priority_score",
            nullable = false
    )
    private Double aiPriorityScore = 0.0;


    /*
     * Indicates whether AI processing is completed.
     */

    @NotNull
    @Column(
            name = "ai_processed",
            nullable = false
    )
    private Boolean aiProcessed = false;


    /*
     * Number of donors recommended by AI.
     */

    @NotNull
    @Min(
            value = 0,
            message = "Recommended donors cannot be negative"
    )
    @Column(
            name = "recommended_donors",
            nullable = false
    )
    private Integer recommendedDonors = 0;


    /*
     * AI generated decision.
     */

    @Column(
            name = "ai_decision",
            columnDefinition = "TEXT"
    )
    private String aiDecision;


    /*
     * Donor search radius in kilometres.
     */

    @NotNull
    @DecimalMin(
            value = "0.0",
            message = "Search radius cannot be negative"
    )
    @Column(
            name = "search_radius_km",
            nullable = false
    )
    private Double searchRadiusKm = 10.0;


    // ==========================================================
    // AUDIT INFORMATION
    // ==========================================================

    @NotNull
    @Column(
            name = "created_at",
            nullable = false,
            updatable = false
    )
    private LocalDateTime createdAt;


    @NotNull
    @Column(
            name = "updated_at",
            nullable = false
    )
    private LocalDateTime updatedAt;


    // ==========================================================
    // SOFT DELETE
    // ==========================================================

    @NotNull
    @Column(
            name = "active",
            nullable = false
    )
    private Boolean active = true;


    // ==========================================================
    // CREATE
    // ==========================================================

    @PrePersist
    protected void onCreate() {

        LocalDateTime now =
                LocalDateTime.now();

        createdAt = now;
        updatedAt = now;

        initializeDefaults();

        validateRequestData();
    }


    // ==========================================================
    // UPDATE
    // ==========================================================

    @PreUpdate
    protected void onUpdate() {

        updatedAt =
                LocalDateTime.now();

        initializeDefaults();

        validateRequestData();
    }


    // ==========================================================
    // DEFAULT VALUES
    // ==========================================================

    private void initializeDefaults() {

        if (status == null) {
            status = RequestStatus.PENDING;
        }

        if (reservedUnits == null) {
            reservedUnits = 0;
        }

        if (aiPriorityScore == null) {
            aiPriorityScore = 0.0;
        }

        if (aiProcessed == null) {
            aiProcessed = false;
        }

        if (recommendedDonors == null) {
            recommendedDonors = 0;
        }

        if (searchRadiusKm == null) {
            searchRadiusKm = 10.0;
        }

        if (active == null) {
            active = true;
        }
    }


    // ==========================================================
    // ENTITY VALIDATION
    // ==========================================================

    private void validateRequestData() {

        // ------------------------------------------------------
        // HOSPITAL
        // ------------------------------------------------------

        if (hospital == null) {

            throw new IllegalStateException(
                    "Hospital is required."
            );
        }


        // ------------------------------------------------------
        // PATIENT
        // ------------------------------------------------------

        if (patientName == null ||
                patientName.isBlank()) {

            throw new IllegalStateException(
                    "Patient Name is required."
            );
        }

        if (patientAge == null ||
                patientAge < 1 ||
                patientAge > 120) {

            throw new IllegalStateException(
                    "Patient Age must be between 1 and 120."
            );
        }

        if (patientContactMobile == null ||
                !patientContactMobile.matches(
                        "^[6-9]\\d{9}$"
                )) {

            throw new IllegalStateException(
                    "Enter a valid patient mobile number."
            );
        }


        // ------------------------------------------------------
        // BLOOD REQUIREMENT
        // ------------------------------------------------------

        if (bloodGroup == null) {

            throw new IllegalStateException(
                    "Blood Group is required."
            );
        }

        if (unitsRequired == null ||
                unitsRequired <= 0) {

            throw new IllegalStateException(
                    "Units Required must be greater than zero."
            );
        }


        // ------------------------------------------------------
        // RESERVED UNITS
        // ------------------------------------------------------

        if (reservedUnits == null ||
                reservedUnits < 0) {

            throw new IllegalStateException(
                    "Reserved units cannot be negative."
            );
        }

        if (reservedUnits > unitsRequired) {

            throw new IllegalStateException(
                    "Reserved units cannot exceed required units."
            );
        }


        // ------------------------------------------------------
        // REQUIRED DATE
        // ------------------------------------------------------

        if (requiredDate == null) {

            throw new IllegalStateException(
                    "Required Date is required."
            );
        }


        // ------------------------------------------------------
        // AI VALIDATION
        // ------------------------------------------------------

        if (aiPriorityScore == null ||
                aiPriorityScore < 0 ||
                aiPriorityScore > 100) {

            throw new IllegalStateException(
                    "AI Priority Score must be between 0 and 100."
            );
        }

        if (recommendedDonors == null ||
                recommendedDonors < 0) {

            throw new IllegalStateException(
                    "Recommended donors cannot be negative."
            );
        }

        if (searchRadiusKm == null ||
                searchRadiusKm < 0) {

            throw new IllegalStateException(
                    "Search radius cannot be negative."
            );
        }
    }
}