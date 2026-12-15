package com.smartblood.backend.dto.admin.response;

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
public class AdminBloodRequestResponse {

    // ==========================================
    // REQUEST INFORMATION
    // ==========================================

    private Long id;

    private Integer reservedUnits;


    // ==========================================
    // PATIENT INFORMATION
    // ==========================================

    private String patientName;

    private Integer patientAge;

    private String patientContactMobile;


    // ==========================================
    // BLOOD REQUIREMENT
    // ==========================================

    private BloodGroup bloodGroup;

    private Integer unitsRequired;

    private String reason;


    // ==========================================
    // URGENCY INFORMATION
    // ==========================================

    private String patientCondition;

    private UrgencyLevel urgencyLevel;

    private LocalDate requiredDate;

    private LocalDateTime requiredBefore;


    // ==========================================
    // CONTACT INFORMATION
    // ==========================================

    private String contactPersonName;

    private String contactPersonMobile;


    // ==========================================
    // REQUEST STATUS
    // ==========================================

    private RequestStatus status;

    private Boolean active;


    // ==========================================
    // AI INFORMATION
    // ==========================================

    private Double aiPriorityScore;

    private Boolean aiProcessed;

    private Integer recommendedDonors;

    private String aiDecision;

    private Double searchRadiusKm;


    // ==========================================
    // HOSPITAL INFORMATION
    // ==========================================

    private Long hospitalId;

    private String hospitalName;

    private String hospitalCity;

    private String hospitalDistrict;

    private String hospitalState;


    // ==========================================
    // BLOOD BANK INFORMATION
    // ==========================================

    private Long fulfilledByBloodBankId;

    private String fulfilledByBloodBankName;


    // ==========================================
    // AUDIT INFORMATION
    // ==========================================

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}