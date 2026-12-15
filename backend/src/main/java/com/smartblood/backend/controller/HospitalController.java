package com.smartblood.backend.controller.hospital;

import com.smartblood.backend.dto.hospital.request.HospitalRegisterRequest;
import com.smartblood.backend.dto.hospital.request.UpdateHospitalRequest;

import com.smartblood.backend.dto.hospital.response.HospitalDashboardResponse;
import com.smartblood.backend.dto.hospital.response.HospitalProfileResponse;
import com.smartblood.backend.dto.hospital.response.HospitalRegisterResponse;
import com.smartblood.backend.dto.hospital.response.HospitalStatisticsResponse;

import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import com.smartblood.backend.service.hospital.HospitalService;

import jakarta.validation.Valid;

import lombok.RequiredArgsConstructor;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import org.springframework.security.core.Authentication;

import org.springframework.web.bind.annotation.*;

import java.util.List;


@RestController
@RequestMapping("/api/hospitals")
@RequiredArgsConstructor
@CrossOrigin(origins = "*")
public class HospitalController {

    private final HospitalService hospitalService;


    // ==========================================
    // Register Hospital
    // ==========================================

    @PostMapping("/register")
    public ResponseEntity<HospitalRegisterResponse> registerHospital(
            @Valid @RequestBody HospitalRegisterRequest request) {

        HospitalRegisterResponse response =
                hospitalService.registerHospital(request);

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(response);
    }


    // ==========================================
    // Get All Active Hospitals
    // ==========================================

    @GetMapping
    public ResponseEntity<List<HospitalProfileResponse>>
    getAllHospitals() {

        return ResponseEntity.ok(
                hospitalService.getAllHospitals()
        );
    }


    // ==========================================
    // My Hospital Profile
    // ==========================================

    @GetMapping("/my-profile")
    public ResponseEntity<HospitalProfileResponse>
    getMyHospitalProfile(
            Authentication authentication) {

        String email = authentication.getName();

        HospitalProfileResponse response =
                hospitalService.getMyHospitalProfile(email);

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // My Hospital Dashboard
    // ==========================================

    @GetMapping("/my-dashboard")
    public ResponseEntity<HospitalDashboardResponse>
    getMyHospitalDashboard(
            Authentication authentication) {

        String email = authentication.getName();

        HospitalDashboardResponse response =
                hospitalService.getMyHospitalDashboard(email);

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // My Hospital Statistics
    // ==========================================

    @GetMapping("/my-statistics")
    public ResponseEntity<HospitalStatisticsResponse>
    getMyHospitalStatistics(
            Authentication authentication) {

        String email = authentication.getName();

        HospitalStatisticsResponse response =
                hospitalService.getMyHospitalStatistics(email);

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // Get Hospital By ID
    // ==========================================

    @GetMapping("/{id}")
    public ResponseEntity<HospitalProfileResponse>
    getHospitalById(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                hospitalService.getHospitalById(id)
        );
    }


    // ==========================================
    // Update Hospital
    // ==========================================

    @PutMapping("/{id}")
    public ResponseEntity<HospitalProfileResponse>
    updateHospital(
            @PathVariable Long id,
            @Valid @RequestBody UpdateHospitalRequest request) {

        HospitalProfileResponse response =
                hospitalService.updateHospital(
                        id,
                        request
                );

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // Soft Delete Hospital
    // ==========================================

    @DeleteMapping("/{id}")
    public ResponseEntity<String> deleteHospital(
            @PathVariable Long id) {

        hospitalService.deleteHospital(id);

        return ResponseEntity.ok(
                "Hospital deleted successfully."
        );
    }


    // ==========================================
    // Verify Hospital
    // ==========================================

    @PatchMapping("/{id}/verify")
    public ResponseEntity<HospitalProfileResponse>
    verifyHospital(
            @PathVariable Long id) {

        HospitalProfileResponse response =
                hospitalService.verifyHospital(id);

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // Reject Hospital
    // ==========================================

    @PatchMapping("/{id}/reject")
    public ResponseEntity<HospitalProfileResponse>
    rejectHospital(
            @PathVariable Long id) {

        HospitalProfileResponse response =
                hospitalService.rejectHospital(id);

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // Update Hospital Status
    // ==========================================

    @PatchMapping("/{id}/status")
    public ResponseEntity<HospitalProfileResponse>
    updateHospitalStatus(
            @PathVariable Long id,
            @RequestParam HospitalStatus hospitalStatus) {

        HospitalProfileResponse response =
                hospitalService.updateHospitalStatus(
                        id,
                        hospitalStatus
                );

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // Activate / Deactivate Hospital
    // ==========================================

    @PatchMapping("/{id}/active")
    public ResponseEntity<HospitalProfileResponse>
    updateHospitalActiveStatus(
            @PathVariable Long id,
            @RequestParam Boolean active) {

        HospitalProfileResponse response =
                hospitalService.updateHospitalActiveStatus(
                        id,
                        active
                );

        return ResponseEntity.ok(response);
    }


    // ==========================================
    // Search by Hospital Name
    // ==========================================

    @GetMapping("/search/name/{hospitalName}")
    public ResponseEntity<List<HospitalProfileResponse>>
    getHospitalsByName(
            @PathVariable String hospitalName) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByName(
                        hospitalName
                )
        );
    }


    // ==========================================
    // Search by Hospital Type
    // ==========================================

    @GetMapping("/search/type/{hospitalType}")
    public ResponseEntity<List<HospitalProfileResponse>>
    getHospitalsByType(
            @PathVariable HospitalType hospitalType) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByType(
                        hospitalType
                )
        );
    }


    // ==========================================
    // Search by City
    // ==========================================

    @GetMapping("/search/city/{city}")
    public ResponseEntity<List<HospitalProfileResponse>>
    getHospitalsByCity(
            @PathVariable String city) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByCity(
                        city
                )
        );
    }


    // ==========================================
    // Search by District
    // ==========================================

    @GetMapping("/search/district/{district}")
    public ResponseEntity<List<HospitalProfileResponse>>
    getHospitalsByDistrict(
            @PathVariable String district) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByDistrict(
                        district
                )
        );
    }


    // ==========================================
    // Search by State
    // ==========================================

    @GetMapping("/search/state/{state}")
    public ResponseEntity<List<HospitalProfileResponse>>
    getHospitalsByState(
            @PathVariable String state) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByState(
                        state
                )
        );
    }


    // ==========================================
    // Trauma Centers
    // ==========================================

    @GetMapping("/trauma-centers")
    public ResponseEntity<List<HospitalProfileResponse>>
    getTraumaCenters() {

        return ResponseEntity.ok(
                hospitalService.getTraumaCenters()
        );
    }


    // ==========================================
    // ICU Hospitals
    // ==========================================

    @GetMapping("/icu")
    public ResponseEntity<List<HospitalProfileResponse>>
    getICUHospitals() {

        return ResponseEntity.ok(
                hospitalService.getICUHospitals()
        );
    }


    // ==========================================
    // Organ Donation Centers
    // ==========================================

    @GetMapping("/organ-donation")
    public ResponseEntity<List<HospitalProfileResponse>>
    getOrganDonationCenters() {

        return ResponseEntity.ok(
                hospitalService.getOrganDonationCenters()
        );
    }


    // ==========================================
    // 24x7 Hospitals
    // ==========================================

    @GetMapping("/24x7")
    public ResponseEntity<List<HospitalProfileResponse>>
    get24x7Hospitals() {

        return ResponseEntity.ok(
                hospitalService.get24x7Hospitals()
        );
    }


    // ==========================================
    // Search by Verification Status
    // ==========================================

    @GetMapping("/verification-status/{verificationStatus}")
    public ResponseEntity<List<HospitalProfileResponse>>
    getHospitalsByVerificationStatus(
            @PathVariable
            HospitalVerificationStatus verificationStatus) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByVerificationStatus(
                        verificationStatus
                )
        );
    }


    // ==========================================
    // Search by Hospital Status
    // ==========================================

    @GetMapping("/status/{hospitalStatus}")
    public ResponseEntity<List<HospitalProfileResponse>>
    getHospitalsByStatus(
            @PathVariable HospitalStatus hospitalStatus) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByStatus(
                        hospitalStatus
                )
        );
    }


    // ==========================================
    // Hospital Dashboard By ID
    // ==========================================

    @GetMapping("/{id}/dashboard")
    public ResponseEntity<HospitalDashboardResponse>
    getHospitalDashboard(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                hospitalService.getHospitalDashboard(id)
        );
    }


    // ==========================================
    // Dashboard Statistics
    // ==========================================

    @GetMapping("/statistics/total")
    public ResponseEntity<Long> getTotalHospitals() {

        return ResponseEntity.ok(
                hospitalService.getTotalHospitals()
        );
    }


    @GetMapping("/statistics/active")
    public ResponseEntity<Long> getActiveHospitals() {

        return ResponseEntity.ok(
                hospitalService.getActiveHospitals()
        );
    }


    @GetMapping("/statistics/verified")
    public ResponseEntity<Long> getVerifiedHospitals() {

        return ResponseEntity.ok(
                hospitalService.getVerifiedHospitals()
        );
    }


    @GetMapping("/statistics/type/{hospitalType}")
    public ResponseEntity<Long> getHospitalsByTypeCount(
            @PathVariable HospitalType hospitalType) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByTypeCount(
                        hospitalType
                )
        );
    }


    @GetMapping("/statistics/district/{district}")
    public ResponseEntity<Long> getHospitalsByDistrictCount(
            @PathVariable String district) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByDistrictCount(
                        district
                )
        );
    }


    @GetMapping("/statistics/state/{state}")
    public ResponseEntity<Long> getHospitalsByStateCount(
            @PathVariable String state) {

        return ResponseEntity.ok(
                hospitalService.getHospitalsByStateCount(
                        state
                )
        );
    }
}