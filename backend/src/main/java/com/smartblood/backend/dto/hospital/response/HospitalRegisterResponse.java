package com.smartblood.backend.dto.hospital.response;

import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class HospitalRegisterResponse {

    // ==========================================
    // Hospital Information
    // ==========================================

    private Long id;

    private String hospitalName;

    private HospitalType hospitalType;


    // ==========================================
    // Contact Information
    // ==========================================

    private String email;

    private String phoneNumber;


    // ==========================================
    // Location Information
    // ==========================================

    private String city;

    private String district;

    private String state;


    // ==========================================
    // Status Information
    // ==========================================

    private HospitalStatus hospitalStatus;

    private HospitalVerificationStatus verificationStatus;


    // ==========================================
    // Response Message
    // ==========================================

    private String message;
}