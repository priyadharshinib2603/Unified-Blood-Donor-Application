package com.smartblood.backend.controller.admin;

import com.smartblood.backend.dto.admin.request.AdminHospitalUpdateRequest;
import com.smartblood.backend.dto.admin.response.AdminHospitalListResponse;
import com.smartblood.backend.dto.admin.response.AdminHospitalResponse;
import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import com.smartblood.backend.service.admin.AdminHospitalService;

import com.smartblood.backend.dto.admin.request.AdminHospitalActiveRequest;
import jakarta.validation.Valid;

import lombok.RequiredArgsConstructor;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin/hospitals")
@RequiredArgsConstructor
public class AdminHospitalController {

    private final AdminHospitalService adminHospitalService;


    // ==========================================
    // GET ALL HOSPITALS
    // ==========================================

    @GetMapping
    public ResponseEntity<AdminHospitalListResponse> getHospitals(

            @RequestParam(required = false)
            String search,

            @RequestParam(required = false)
            HospitalType hospitalType,

            @RequestParam(required = false)
            HospitalStatus hospitalStatus,

            @RequestParam(required = false)
            HospitalVerificationStatus verificationStatus,

            @RequestParam(required = false)
            Boolean active,

            @RequestParam(defaultValue = "0")
            int page,

            @RequestParam(defaultValue = "10")
            int size
    ) {

        AdminHospitalListResponse response =
                adminHospitalService.getHospitals(
                        search,
                        hospitalType,
                        hospitalStatus,
                        verificationStatus,
                        active,
                        page,
                        size
                );

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // GET SINGLE HOSPITAL
    // ==========================================

    @GetMapping("/{hospitalId}")
    public ResponseEntity<AdminHospitalResponse> getHospital(
            @PathVariable Long hospitalId
    ) {

        AdminHospitalResponse response =
                adminHospitalService.getHospital(
                        hospitalId
                );

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // UPDATE HOSPITAL
    // ==========================================

    @PutMapping("/{hospitalId}")
    public ResponseEntity<AdminHospitalResponse> updateHospital(

            @PathVariable Long hospitalId,

            @Valid
            @RequestBody
            AdminHospitalUpdateRequest request
    ) {

        AdminHospitalResponse response =
                adminHospitalService.updateHospital(
                        hospitalId,
                        request
                );

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // ACTIVATE / DEACTIVATE HOSPITAL
    // ==========================================

    // ==========================================
// ACTIVATE / DEACTIVATE HOSPITAL
// ==========================================

    @PatchMapping("/{hospitalId}/active")
    public ResponseEntity<AdminHospitalResponse> updateActiveStatus(

            @PathVariable Long hospitalId,

            @Valid
            @RequestBody
            AdminHospitalActiveRequest request
    ) {

        AdminHospitalResponse response =
                adminHospitalService.updateActiveStatus(
                        hospitalId,
                        request.getActive()
                );

        return ResponseEntity.ok(response);
    }
}