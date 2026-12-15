package com.smartblood.backend.dto.bloodbank.response;

import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.enums.PatientCondition;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.enums.common.UrgencyLevel;
import com.smartblood.backend.enums.donor.BloodGroup;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class BloodBankRequestResponse {

    // ==========================================================
    // REQUEST INFORMATION
    // ==========================================================

    private Long requestId;

    private RequestStatus status;

    private Boolean active;


    // ==========================================================
    // PATIENT INFORMATION
    // ==========================================================

    private String patientName;

    private Integer patientAge;

    private String patientContactMobile;


    // ==========================================================
    // BLOOD REQUIREMENT
    // ==========================================================

    private BloodGroup bloodGroup;

    private Integer unitsRequired;

    private String reason;

    private LocalDate requiredDate;


    // ==========================================================
    // URGENCY INFORMATION
    // ==========================================================

    private PatientCondition patientCondition;

    private UrgencyLevel urgencyLevel;

    private LocalDateTime requiredBefore;


    // ==========================================================
    // CONTACT PERSON
    // ==========================================================

    private String contactPersonName;

    private String contactPersonMobile;


    // ==========================================================
    // HOSPITAL INFORMATION
    // ==========================================================

    private Long hospitalId;

    private String hospitalName;

    private String hospitalPhoneNumber;

    private String hospitalCity;

    private String hospitalDistrict;

    private String hospitalAddress;


    // ==========================================================
    // AI INFORMATION
    // ==========================================================

    private Double aiPriorityScore;

    private Boolean aiProcessed;

    private String aiDecision;

    private Integer recommendedDonors;

    private Double searchRadiusKm;


    // ==========================================================
    // INVENTORY AVAILABILITY
    // ==========================================================

    private Integer availableUnits;

    private Boolean bloodAvailable;

    private Boolean sufficientUnits;

    private String availabilityStatus;


    // ==========================================================
    // RESERVED UNITS
    // ==========================================================

    private Integer reservedUnits;


    // ==========================================================
    // AUDIT INFORMATION
    // ==========================================================

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public BloodBankRequestResponse(
            BloodRequest request) {

        // ------------------------------------------------------
        // REQUEST
        // ------------------------------------------------------

        this.requestId =
                request.getId();

        this.status =
                request.getStatus();

        this.active =
                request.getActive();


        // ------------------------------------------------------
        // PATIENT
        // ------------------------------------------------------

        this.patientName =
                request.getPatientName();

        this.patientAge =
                request.getPatientAge();

        this.patientContactMobile =
                request.getPatientContactMobile();


        // ------------------------------------------------------
        // BLOOD REQUIREMENT
        // ------------------------------------------------------

        this.bloodGroup =
                request.getBloodGroup();

        this.unitsRequired =
                request.getUnitsRequired();

        this.reason =
                request.getReason();

        this.requiredDate =
                request.getRequiredDate();


        // ------------------------------------------------------
        // URGENCY
        // ------------------------------------------------------

        this.patientCondition =
                request.getPatientCondition();

        this.urgencyLevel =
                request.getUrgencyLevel();

        this.requiredBefore =
                request.getRequiredBefore();


        // ------------------------------------------------------
        // CONTACT
        // ------------------------------------------------------

        this.contactPersonName =
                request.getContactPersonName();

        this.contactPersonMobile =
                request.getContactPersonMobile();


        // ------------------------------------------------------
        // HOSPITAL
        // ------------------------------------------------------

        if (request.getHospital() != null) {

            this.hospitalId =
                    request.getHospital()
                            .getId();

            this.hospitalName =
                    request.getHospital()
                            .getHospitalName();

            this.hospitalPhoneNumber =
                    request.getHospital()
                            .getPhoneNumber();

            this.hospitalCity =
                    request.getHospital()
                            .getCity();

            this.hospitalDistrict =
                    request.getHospital()
                            .getDistrict();

            this.hospitalAddress =
                    request.getHospital()
                            .getAddress();
        }


        // ------------------------------------------------------
        // AI
        // ------------------------------------------------------

        this.aiPriorityScore =
                request.getAiPriorityScore();

        this.aiProcessed =
                request.getAiProcessed();

        this.aiDecision =
                request.getAiDecision();

        this.recommendedDonors =
                request.getRecommendedDonors();

        this.searchRadiusKm =
                request.getSearchRadiusKm();


        // ------------------------------------------------------
        // RESERVED UNITS
        // ------------------------------------------------------

        this.reservedUnits =
                request.getReservedUnits();


        // ------------------------------------------------------
        // AUDIT
        // ------------------------------------------------------

        this.createdAt =
                request.getCreatedAt();

        this.updatedAt =
                request.getUpdatedAt();
    }
}