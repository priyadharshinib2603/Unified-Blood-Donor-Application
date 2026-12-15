package com.smartblood.backend.controller;

import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.service.bloodbank.BloodRequestService;

import jakarta.validation.constraints.Positive;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * ==========================================================
 * DONOR EMERGENCY CONTROLLER
 * ==========================================================
 *
 * Handles emergency blood requests displayed to donors.
 *
 * Base API:
 *
 * /api/emergency
 *
 * Supported operations:
 *
 * 1. View active emergency requests
 * 2. View emergency request by ID
 * 3. View pending emergency requests
 * 4. View emergency requests by blood group
 * 5. View emergency requests by status
 *
 * ==========================================================
 */

@RestController
@RequestMapping("/api/emergency")
@CrossOrigin(origins = "*")
public class DonorEmergencyController {

    // ==========================================================
    // DEPENDENCY
    // ==========================================================

    private final BloodRequestService bloodRequestService;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public DonorEmergencyController(
            BloodRequestService bloodRequestService) {

        this.bloodRequestService =
                bloodRequestService;
    }


    // ==========================================================
    // GET ALL ACTIVE EMERGENCY REQUESTS
    // ==========================================================
    //
    // GET /api/emergency/requests
    //
    // Returns all active emergency blood requests.
    //
    // Emergency requests are currently defined as:
    //
    // ACTIVE + PENDING
    //
    // ==========================================================

    @GetMapping("/requests")
    public ResponseEntity<List<BloodRequest>>
    getEmergencyRequests() {

        return ResponseEntity.ok(
                bloodRequestService
                        .getEmergencyRequests()
        );
    }


    // ==========================================================
    // GET EMERGENCY REQUEST BY ID
    // ==========================================================
    //
    // GET /api/emergency/requests/{id}
    //
    // ==========================================================

    @GetMapping("/requests/{id}")
    public ResponseEntity<BloodRequest>
    getEmergencyRequestById(
            @PathVariable @Positive Long id) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getEmergencyRequestById(id)
        );
    }


    // ==========================================================
    // GET PENDING EMERGENCY REQUESTS
    // ==========================================================
    //
    // GET /api/emergency/requests/pending
    //
    // ==========================================================

    @GetMapping("/requests/pending")
    public ResponseEntity<List<BloodRequest>>
    getPendingEmergencyRequests() {

        return ResponseEntity.ok(
                bloodRequestService
                        .getEmergencyRequests()
        );
    }


    // ==========================================================
    // GET EMERGENCY REQUESTS BY BLOOD GROUP
    // ==========================================================
    //
    // GET /api/emergency/requests/bloodgroup/{bloodGroup}
    //
    // Example:
    //
    // /api/emergency/requests/bloodgroup/O_POSITIVE
    //
    // ==========================================================

    @GetMapping("/requests/bloodgroup/{bloodGroup}")
    public ResponseEntity<List<BloodRequest>>
    getEmergencyRequestsByBloodGroup(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getEmergencyRequestsByBloodGroup(
                                bloodGroup
                        )
        );
    }


    // ==========================================================
    // GET EMERGENCY REQUESTS BY STATUS
    // ==========================================================
    //
    // GET /api/emergency/requests/status/{status}
    //
    // Example:
    //
    // /api/emergency/requests/status/PENDING
    //
    // ==========================================================

    @GetMapping("/requests/status/{status}")
    public ResponseEntity<List<BloodRequest>>
    getEmergencyRequestsByStatus(
            @PathVariable RequestStatus status) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getRequestsByStatus(status)
        );
    }
}