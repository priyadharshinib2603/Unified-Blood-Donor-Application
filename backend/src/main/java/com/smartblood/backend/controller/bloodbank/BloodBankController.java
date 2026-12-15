package com.smartblood.backend.controller.bloodbank;

import org.springframework.security.core.Authentication;

// ==========================================================
// BLOOD BANK DTOs
// ==========================================================

import com.smartblood.backend.dto.bloodbank.request.BloodBankRegisterRequest;
import com.smartblood.backend.dto.bloodbank.request.UpdateBloodBankRequest;

import com.smartblood.backend.dto.bloodbank.response.BloodBankDashboardResponse;
import com.smartblood.backend.dto.bloodbank.response.BloodBankProfileResponse;
import com.smartblood.backend.dto.bloodbank.response.BloodBankRegisterResponse;
import com.smartblood.backend.dto.bloodbank.response.BloodBankRequestResponse;


// ==========================================================
// ENTITIES
// ==========================================================

import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.bloodbank.BloodRequest;


// ==========================================================
// ENUMS
// ==========================================================

import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.common.RequestStatus;


// ==========================================================
// SERVICES
// ==========================================================

import com.smartblood.backend.service.bloodbank.BloodBankService;
import com.smartblood.backend.service.bloodbank.BloodRequestService;


// ==========================================================
// VALIDATION
// ==========================================================

import jakarta.validation.Valid;


// ==========================================================
// SPRING
// ==========================================================

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import org.springframework.web.bind.annotation.*;


// ==========================================================
// JAVA
// ==========================================================

import java.util.List;


// ==========================================================
// BLOOD BANK CONTROLLER
// ==========================================================

@RestController
@RequestMapping("/api/blood-banks")
@CrossOrigin(origins = "*")
public class BloodBankController {


    // ==========================================================
    // DEPENDENCIES
    // ==========================================================

    private final BloodBankService bloodBankService;

    private final BloodRequestService bloodRequestService;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public BloodBankController(
            BloodBankService bloodBankService,
            BloodRequestService bloodRequestService) {

        this.bloodBankService = bloodBankService;

        this.bloodRequestService = bloodRequestService;
    }


    // ==========================================================
    // BLOOD BANK REGISTRATION
    // ==========================================================

    @PostMapping
    public ResponseEntity<BloodBankRegisterResponse>
    registerBloodBank(
            @Valid
            @RequestBody BloodBankRegisterRequest request) {

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(
                        bloodBankService
                                .registerBloodBank(request)
                );
    }


    // ==========================================================
    // GET MY PROFILE
    // ==========================================================

    @GetMapping("/my-profile")
    public ResponseEntity<BloodBankProfileResponse>
    getMyProfile(
            Authentication authentication) {

        String email = authentication.getName();

        return ResponseEntity.ok(
                bloodBankService
                        .getMyProfile(email)
        );
    }


    // ==========================================================
    // UPDATE MY PROFILE
    // ==========================================================

    @PutMapping("/my-profile")
    public ResponseEntity<BloodBankProfileResponse>
    updateMyProfile(
            Authentication authentication,
            @Valid
            @RequestBody UpdateBloodBankRequest request) {

        String email = authentication.getName();

        return ResponseEntity.ok(
                bloodBankService
                        .updateMyProfile(
                                email,
                                request
                        )
        );
    }


    // ==========================================================
    // GET MY DASHBOARD
    // ==========================================================

    @GetMapping("/my-dashboard")
    public ResponseEntity<BloodBankDashboardResponse>
    getMyDashboard(
            Authentication authentication) {

        String email = authentication.getName();

        return ResponseEntity.ok(
                bloodBankService
                        .getDashboard(email)
        );
    }


    // ==========================================================
    // GENERAL BLOOD BANK MANAGEMENT
    // ==========================================================

    // IMPORTANT:
    // Only numeric values are accepted as ID.
    // This prevents /my-requests from being interpreted as {id}.

    @GetMapping("/{id:\\d+}")
    public ResponseEntity<BloodBank>
    getBloodBankById(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBankById(id)
        );
    }


    // ==========================================================
    // GET ALL ACTIVE BLOOD BANKS
    // ==========================================================

    @GetMapping
    public ResponseEntity<List<BloodBank>>
    getAllBloodBanks() {

        return ResponseEntity.ok(
                bloodBankService
                        .getAllBloodBanks()
        );
    }


    // ==========================================================
    // GET BLOOD BANK BY EMAIL
    // ==========================================================

    @GetMapping("/email/{email}")
    public ResponseEntity<BloodBank>
    getBloodBankByEmail(
            @PathVariable String email) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBankByEmail(email)
        );
    }


    // ==========================================================
    // UPDATE BLOOD BANK BY ID
    // ==========================================================

    @PutMapping("/{id:\\d+}")
    public ResponseEntity<BloodBankProfileResponse>
    updateBloodBank(
            @PathVariable Long id,
            @Valid
            @RequestBody UpdateBloodBankRequest request) {

        return ResponseEntity.ok(
                bloodBankService
                        .updateBloodBank(
                                id,
                                request
                        )
        );
    }


    // ==========================================================
    // DELETE BLOOD BANK
    // ==========================================================

    @DeleteMapping("/{id:\\d+}")
    public ResponseEntity<String>
    deleteBloodBank(
            @PathVariable Long id) {

        bloodBankService.deleteBloodBank(id);

        return ResponseEntity.ok(
                "Blood Bank deleted successfully."
        );
    }


    // ==========================================================
    // VERIFICATION
    // ==========================================================

    @PutMapping("/{id:\\d+}/verify")
    public ResponseEntity<BloodBank>
    verifyBloodBank(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                bloodBankService
                        .verifyBloodBank(id)
        );
    }


    @PutMapping("/{id:\\d+}/reject")
    public ResponseEntity<BloodBank>
    rejectBloodBank(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                bloodBankService
                        .rejectBloodBank(id)
        );
    }


    @PutMapping("/{id:\\d+}/status")
    public ResponseEntity<BloodBank>
    updateBloodBankStatus(
            @PathVariable Long id,
            @RequestParam BloodBankStatus status) {

        return ResponseEntity.ok(
                bloodBankService
                        .updateBloodBankStatus(
                                id,
                                status
                        )
        );
    }


    @PutMapping("/{id:\\d+}/active")
    public ResponseEntity<BloodBank>
    updateBloodBankActiveStatus(
            @PathVariable Long id,
            @RequestParam Boolean active) {

        return ResponseEntity.ok(
                bloodBankService
                        .updateActiveStatus(
                                id,
                                active
                        )
        );
    }


    // ==========================================================
    // SEARCH
    // ==========================================================

    @GetMapping("/search/name/{name}")
    public ResponseEntity<List<BloodBank>>
    getBloodBanksByName(
            @PathVariable String name) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBanksByName(name)
        );
    }


    @GetMapping("/search/type/{type}")
    public ResponseEntity<List<BloodBank>>
    getBloodBanksByType(
            @PathVariable BloodBankType type) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBanksByType(type)
        );
    }


    @GetMapping("/search/hospital/{hospitalId}")
    public ResponseEntity<List<BloodBank>>
    getBloodBanksByHospitalId(
            @PathVariable Long hospitalId) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBanksByHospitalId(
                                hospitalId
                        )
        );
    }


    @GetMapping("/search/city/{city}")
    public ResponseEntity<List<BloodBank>>
    getBloodBanksByCity(
            @PathVariable String city) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBanksByCity(city)
        );
    }


    @GetMapping("/search/district/{district}")
    public ResponseEntity<List<BloodBank>>
    getBloodBanksByDistrict(
            @PathVariable String district) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBanksByDistrict(
                                district
                        )
        );
    }


    @GetMapping("/search/state/{state}")
    public ResponseEntity<List<BloodBank>>
    getBloodBanksByState(
            @PathVariable String state) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBanksByState(state)
        );
    }


    @GetMapping("/search/pincode/{pincode}")
    public ResponseEntity<List<BloodBank>>
    getBloodBanksByPincode(
            @PathVariable String pincode) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBanksByPincode(
                                pincode
                        )
        );
    }


    @GetMapping("/search/registration/{registrationNumber}")
    public ResponseEntity<BloodBank>
    getBloodBankByRegistrationNumber(
            @PathVariable String registrationNumber) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBankByRegistrationNumber(
                                registrationNumber
                        )
        );
    }


    @GetMapping("/search/license/{licenseNumber}")
    public ResponseEntity<BloodBank>
    getBloodBankByLicenseNumber(
            @PathVariable String licenseNumber) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBankByLicenseNumber(
                                licenseNumber
                        )
        );
    }


    // ==========================================================
    // FACILITY SEARCH
    // ==========================================================

    @GetMapping("/facility/component-separation")
    public ResponseEntity<List<BloodBank>>
    getComponentSeparationBanks() {

        return ResponseEntity.ok(
                bloodBankService
                        .getComponentSeparationBanks()
        );
    }


    @GetMapping("/facility/emergency-service")
    public ResponseEntity<List<BloodBank>>
    getEmergencyServiceBanks() {

        return ResponseEntity.ok(
                bloodBankService
                        .getEmergencyServiceBanks()
        );
    }


    @GetMapping("/facility/storage")
    public ResponseEntity<List<BloodBank>>
    getStorageFacilityBanks() {

        return ResponseEntity.ok(
                bloodBankService
                        .getStorageFacilityBanks()
        );
    }


    @GetMapping("/facility/24x7")
    public ResponseEntity<List<BloodBank>>
    get24x7BloodBanks() {

        return ResponseEntity.ok(
                bloodBankService
                        .get24x7BloodBanks()
        );
    }


    @GetMapping("/search/emergency-level/{level}")
    public ResponseEntity<List<BloodBank>>
    getBloodBanksByEmergencyLevel(
            @PathVariable Integer level) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBanksByEmergencyLevel(
                                level
                        )
        );
    }


    // ==========================================================
    // STATUS / VERIFICATION SEARCH
    // ==========================================================

    @GetMapping("/search/status/{status}")
    public ResponseEntity<List<BloodBank>>
    getBloodBanksByStatus(
            @PathVariable BloodBankStatus status) {

        return ResponseEntity.ok(
                bloodBankService
                        .getBloodBanksByStatus(status)
        );
    }


    @GetMapping("/verified-active")
    public ResponseEntity<List<BloodBank>>
    getVerifiedActiveBloodBanks() {

        return ResponseEntity.ok(
                bloodBankService
                        .getVerifiedActiveBloodBanks()
        );
    }


    // ==========================================================
    // BLOOD BANK REQUEST MANAGEMENT
    // ==========================================================

    // ==========================================================
    // GET MY BLOOD BANK REQUESTS
    // ==========================================================
    //
    // Flutter:
    // GET /api/blood-banks/my-requests
    //
    // Authentication identifies the logged-in blood bank.
    //
    // ==========================================================

    @GetMapping("/my-requests")
    public ResponseEntity<List<BloodBankRequestResponse>>
    getMyBloodBankRequests(
            Authentication authentication) {

        String email = authentication.getName();

        BloodBank bloodBank =
                bloodBankService
                        .getBloodBankByEmail(email);

        return ResponseEntity.ok(
                bloodRequestService
                        .getBloodBankRequests(
                                bloodBank.getId()
                        )
        );
    }

    // ==========================================================
// GET MY PENDING BLOOD BANK REQUESTS
// ==========================================================
//
// Flutter:
// GET /api/blood-banks/my-requests/pending
//
// Authentication identifies the logged-in blood bank.
//
// ==========================================================

    @GetMapping("/my-requests/pending")
    public ResponseEntity<List<BloodBankRequestResponse>>
    getMyPendingBloodBankRequests(
            Authentication authentication) {

        String email = authentication.getName();

        BloodBank bloodBank =
                bloodBankService
                        .getBloodBankByEmail(email);

        return ResponseEntity.ok(
                bloodRequestService
                        .getPendingBloodBankRequests(
                                bloodBank.getId()
                        )
        );
    }

// ==========================================================
// GET MY BLOOD BANK REQUESTS BY STATUS
// ==========================================================
//
// Flutter:
// GET /api/blood-banks/my-requests/status/{status}
//
// Examples:
// GET /api/blood-banks/my-requests/status/APPROVED
// GET /api/blood-banks/my-requests/status/REJECTED
// GET /api/blood-banks/my-requests/status/COMPLETED
//
// Authentication identifies the logged-in blood bank.
//
// ==========================================================

    @GetMapping("/my-requests/status/{status}")
    public ResponseEntity<List<BloodBankRequestResponse>>
    getMyBloodBankRequestsByStatus(
            Authentication authentication,
            @PathVariable RequestStatus status) {

        String email =
                authentication.getName();

        BloodBank bloodBank =
                bloodBankService
                        .getBloodBankByEmail(email);

        return ResponseEntity.ok(
                bloodRequestService
                        .getBloodBankRequestsByStatus(
                                status,
                                bloodBank.getId()
                        )
        );
    }
    // ==========================================================
    // GET MY SINGLE REQUEST
    // ==========================================================
    //
    // Flutter:
    // GET /api/blood-banks/my-requests/{requestId}
    //
    // ==========================================================

    @GetMapping("/my-requests/{requestId:\\d+}")
    public ResponseEntity<BloodBankRequestResponse>
    getMyBloodBankRequestById(
            Authentication authentication,
            @PathVariable Long requestId) {

        String email = authentication.getName();

        BloodBank bloodBank =
                bloodBankService
                        .getBloodBankByEmail(email);

        return ResponseEntity.ok(
                bloodRequestService
                        .getBloodBankRequestById(
                                requestId,
                                bloodBank.getId()
                        )
        );
    }

    // ==========================================================
// APPROVE MY BLOOD BANK REQUEST
// ==========================================================

    @PutMapping("/my-requests/{requestId:\\d+}/approve")
    public ResponseEntity<BloodRequest>
    approveMyBloodBankRequest(
            @PathVariable Long requestId,
            Authentication authentication) {

        String email =
                authentication.getName();

        Long bloodBankId =
                bloodBankService
                        .getMyProfile(email)
                        .getId();

        return ResponseEntity.ok(
                bloodRequestService
                        .approveRequest(
                                requestId,
                                bloodBankId
                        )
        );
    }

    // ==========================================================
// REJECT MY BLOOD BANK REQUEST
// ==========================================================

    @PutMapping("/my-requests/{requestId:\\d+}/reject")
    public ResponseEntity<BloodRequest>
    rejectMyBloodBankRequest(
            @PathVariable Long requestId,
            Authentication authentication) {

        String email =
                authentication.getName();

        Long bloodBankId =
                bloodBankService
                        .getMyProfile(email)
                        .getId();

        return ResponseEntity.ok(
                bloodRequestService
                        .rejectRequest(
                                requestId,
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // GET ALL REQUESTS FOR BLOOD BANK
    // ==========================================================

    @GetMapping("/{bloodBankId:\\d+}/requests")
    public ResponseEntity<List<BloodBankRequestResponse>>
    getBloodBankRequests(
            @PathVariable Long bloodBankId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getBloodBankRequests(
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // GET PENDING REQUESTS
    // ==========================================================

    @GetMapping("/{bloodBankId:\\d+}/requests/pending")
    public ResponseEntity<List<BloodBankRequestResponse>>
    getPendingBloodBankRequests(
            @PathVariable Long bloodBankId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getPendingBloodBankRequests(
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // GET REQUESTS BY STATUS
    // ==========================================================

    @GetMapping(
            "/{bloodBankId:\\d+}/requests/status/{status}"
    )
    public ResponseEntity<List<BloodBankRequestResponse>>
    getBloodBankRequestsByStatus(
            @PathVariable Long bloodBankId,
            @PathVariable RequestStatus status) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getBloodBankRequestsByStatus(
                                status,
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // GET SINGLE BLOOD BANK REQUEST
    // ==========================================================

    @GetMapping(
            "/{bloodBankId:\\d+}/requests/{requestId:\\d+}"
    )
    public ResponseEntity<BloodBankRequestResponse>
    getBloodBankRequestById(
            @PathVariable Long bloodBankId,
            @PathVariable Long requestId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getBloodBankRequestById(
                                requestId,
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // APPROVE REQUEST
    // ==========================================================

    @PutMapping(
            "/{bloodBankId:\\d+}/requests/{requestId:\\d+}/approve"
    )
    public ResponseEntity<BloodRequest>
    approveRequest(
            @PathVariable Long bloodBankId,
            @PathVariable Long requestId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .approveRequest(
                                requestId,
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // REJECT REQUEST
    // ==========================================================

    @PutMapping(
            "/{bloodBankId:\\d+}/requests/{requestId:\\d+}/reject"
    )
    public ResponseEntity<BloodRequest>
    rejectRequest(
            @PathVariable Long bloodBankId,
            @PathVariable Long requestId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .rejectRequest(
                                requestId,
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // REQUEST STATUS MANAGEMENT
    // ==========================================================

    @PutMapping("/requests/{id:\\d+}/fulfill")
    public ResponseEntity<BloodRequest>
    fulfillRequest(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                bloodRequestService
                        .fulfillRequest(id)
        );
    }


    @PutMapping("/requests/{id:\\d+}/complete")
    public ResponseEntity<BloodRequest>
    completeRequest(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                bloodRequestService
                        .completeRequest(id)
        );
    }


    @PutMapping("/requests/{id:\\d+}/cancel")
    public ResponseEntity<BloodRequest>
    cancelRequest(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                bloodRequestService
                        .cancelRequest(id)
        );
    }


    @PutMapping("/requests/{id:\\d+}/expire")
    public ResponseEntity<BloodRequest>
    expireRequest(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                bloodRequestService
                        .expireRequest(id)
        );
    }
}