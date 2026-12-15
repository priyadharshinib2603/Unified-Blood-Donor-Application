package com.smartblood.backend.dto.hospital.request;

import com.smartblood.backend.enums.common.UrgencyLevel;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.enums.PatientCondition;

import jakarta.validation.constraints.FutureOrPresent;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class CreateBloodRequest {

    // ==========================================
    // Patient Information
    // ==========================================

    @NotBlank(
            message = "Patient Name is required"
    )
    private String patientName;


    @NotNull(
            message = "Patient Age is required"
    )
    @Min(
            value = 0,
            message = "Patient age cannot be negative"
    )
    @Max(
            value = 120,
            message = "Patient age cannot exceed 120"
    )
    private Integer patientAge;


    @NotBlank(
            message = "Patient Contact is required"
    )
    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid 10-digit patient contact number"
    )
    private String patientContactMobile;


    // ==========================================
    // Blood Requirement
    // ==========================================

    @NotNull(
            message = "Blood Group is required"
    )
    private BloodGroup bloodGroup;


    @NotNull(
            message = "Units Required is required"
    )
    @Min(
            value = 1,
            message = "Units Required must be at least 1"
    )
    private Integer unitsRequired;


    @NotBlank(
            message = "Reason is required"
    )
    private String reason;


    @NotNull(
            message = "Required Date is required"
    )
    @FutureOrPresent(
            message = "Required Date cannot be in the past"
    )
    private LocalDate requiredDate;


    // ==========================================
    // Urgency Information
    // ==========================================

    @NotNull(
            message = "Patient Condition is required"
    )
    private PatientCondition patientCondition;


    @NotNull(
            message = "Urgency Level is required"
    )
    private UrgencyLevel urgencyLevel;


    private LocalDateTime requiredBefore;


    // ==========================================
    // Request Contact Information
    // ==========================================

    @NotBlank(
            message = "Contact Person Name is required"
    )
    private String contactPersonName;


    @NotBlank(
            message = "Contact Person Mobile is required"
    )
    @Pattern(
            regexp = "^[6-9]\\d{9}$",
            message = "Enter a valid 10-digit contact number"
    )
    private String contactPersonMobile;

}