package com.smartblood.backend.controller.donor;

import com.smartblood.backend.entity.donor.DonorBloodRequest;
import com.smartblood.backend.service.donor.DonorBloodRequestService;

import lombok.RequiredArgsConstructor;

import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/donor-blood-requests")
@RequiredArgsConstructor
@CrossOrigin(origins = "*")
public class DonorBloodRequestController {

    private final DonorBloodRequestService
            donorBloodRequestService;


    // ==========================================
    // GET MY BLOOD REQUESTS
    // ==========================================
    //
    // Returns blood requests sent to the
    // currently logged-in donor.
    //
    // JWT email
    //      ↓
    // Donor
    //      ↓
    // Donor ID
    //      ↓
    // DonorBloodRequest
    //
    // ==========================================

    @GetMapping("/my-requests")
    public ResponseEntity<List<DonorBloodRequest>>
    getMyRequests(
            Authentication authentication) {

        // ==========================================
        // Get Logged-in Donor Email
        // ==========================================

        String email =
                authentication.getName();


        // ==========================================
        // Get Requests For Logged-in Donor
        // ==========================================

        List<DonorBloodRequest> requests =
                donorBloodRequestService
                        .getRequestsForDonorByEmail(
                                email
                        );


        // ==========================================
        // Return Requests
        // ==========================================

        return ResponseEntity.ok(
                requests
        );
    }


    // ==========================================
    // GET REQUESTS BY DONOR ID
    // ==========================================
    //
    // Internal/testing endpoint.
    //
    // Returns all requests assigned to
    // the specified donor.
    //
    // ==========================================

    @GetMapping("/donor/{donorId}")
    public ResponseEntity<List<DonorBloodRequest>>
    getRequestsForDonor(
            @PathVariable Long donorId) {

        return ResponseEntity.ok(
                donorBloodRequestService
                        .getRequestsForDonor(
                                donorId
                        )
        );
    }


    // ==========================================
    // CHECK ENOUGH ACCEPTED DONORS
    // ==========================================
    //
    // Checks whether enough donors have
    // accepted the blood request.
    //
    // true
    //      → enough donors accepted
    //
    // false
    //      → continue donor search
    //
    // ==========================================

    @GetMapping(
            "/blood-request/{bloodRequestId}/enough-donors"
    )
    public ResponseEntity<Boolean>
    hasEnoughAcceptedDonors(
            @PathVariable Long bloodRequestId) {

        return ResponseEntity.ok(
                donorBloodRequestService
                        .hasEnoughAcceptedDonorsByRequestId(
                                bloodRequestId
                        )
        );
    }


    // ==========================================
    // ACCEPT DONOR REQUEST
    // ==========================================
    //
    // Donor accepts a blood donation request.
    //
    // The donor ID is obtained from the
    // authenticated user instead of being
    // manually supplied by the frontend.
    //
    // ==========================================

    @PutMapping("/{donorRequestId}/accept")
    public ResponseEntity<DonorBloodRequest>
    acceptRequest(
            Authentication authentication,
            @PathVariable Long donorRequestId) {

        String email =
                authentication.getName();


        DonorBloodRequest response =
                donorBloodRequestService
                        .acceptRequestByEmail(
                                donorRequestId,
                                email
                        );


        return ResponseEntity.ok(
                response
        );
    }


    // ==========================================
    // REJECT DONOR REQUEST
    // ==========================================
    //
    // Donor rejects a blood donation request.
    //
    // ==========================================

    @PutMapping("/{donorRequestId}/reject")
    public ResponseEntity<DonorBloodRequest>
    rejectRequest(
            Authentication authentication,
            @PathVariable Long donorRequestId) {

        String email =
                authentication.getName();


        DonorBloodRequest response =
                donorBloodRequestService
                        .rejectRequestByEmail(
                                donorRequestId,
                                email
                        );


        return ResponseEntity.ok(
                response
        );
    }


    // ==========================================
    // ESCALATE TO 30 KM
    // ==========================================
    //
    // Used when the initial 10 KM search does
    // not produce enough accepted donors.
    //
    // Workflow:
    //
    // 10 KM
    //   ↓
    // Check accepted donors
    //   ↓
    // Enough?
    //   ├── YES → Stop
    //   │
    //   └── NO
    //        ↓
    //      30 KM
    //
    // ==========================================

    @PostMapping(
            "/blood-request/{bloodRequestId}/escalate"
    )
    public ResponseEntity<List<DonorBloodRequest>>
    escalateToThirtyKilometers(
            @PathVariable Long bloodRequestId) {

        List<DonorBloodRequest> requests =
                donorBloodRequestService
                        .escalateToThirtyKilometers(
                                bloodRequestId
                        );


        return ResponseEntity.ok(
                requests
        );
    }
}