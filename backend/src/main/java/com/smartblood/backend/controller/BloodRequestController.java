package com.smartblood.backend.controller;

import com.smartblood.backend.dto.bloodbank.response.BloodBankRequestResponse;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.service.bloodbank.BloodRequestService;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/requests")
@CrossOrigin(origins = "*")
public class BloodRequestController {

    // ==========================================================
    // DEPENDENCY
    // ==========================================================

    private final BloodRequestService bloodRequestService;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public BloodRequestController(
            BloodRequestService bloodRequestService) {

        this.bloodRequestService =
                bloodRequestService;
    }


    // ==========================================================
    // CREATE BLOOD REQUEST
    // ==========================================================

    @PostMapping
    public ResponseEntity<BloodRequest> saveRequest(
            @Valid @RequestBody BloodRequest request) {

        BloodRequest savedRequest =
                bloodRequestService.saveRequest(request);

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(savedRequest);
    }


    // ==========================================================
    // GET ALL ACTIVE REQUESTS
    // ==========================================================

    @GetMapping
    public ResponseEntity<List<BloodRequest>>
    getAllRequests() {

        return ResponseEntity.ok(
                bloodRequestService.getAllRequests()
        );
    }

    // ==========================================================
    // GET REQUEST BY ID
    // ==========================================================

    @GetMapping("/{id}")
    public ResponseEntity<BloodRequest>
    getRequestById(
            @PathVariable @Positive Long id) {

        return ResponseEntity.ok(
                bloodRequestService.getRequestById(id)
        );
    }


    // ==========================================================
    // UPDATE BLOOD REQUEST
    // ==========================================================

    @PutMapping("/{id}")
    public ResponseEntity<BloodRequest>
    updateRequest(
            @PathVariable @Positive Long id,
            @Valid @RequestBody BloodRequest request) {

        return ResponseEntity.ok(
                bloodRequestService.updateRequest(
                        id,
                        request
                )
        );
    }


    // ==========================================================
    // DELETE BLOOD REQUEST
    // ==========================================================

    @DeleteMapping("/{id}")
    public ResponseEntity<String>
    deleteRequest(
            @PathVariable @Positive Long id) {

        bloodRequestService.deleteRequest(id);

        return ResponseEntity.ok(
                "Blood Request deleted successfully."
        );
    }


    // ==========================================================
    // GET PENDING REQUESTS
    // ==========================================================

    @GetMapping("/pending")
    public ResponseEntity<List<BloodRequest>>
    getPendingRequests() {

        return ResponseEntity.ok(
                bloodRequestService.getPendingRequests()
        );
    }


    // ==========================================================
    // GET REQUESTS BY STATUS
    // ==========================================================

    @GetMapping("/status/{status}")
    public ResponseEntity<List<BloodRequest>>
    getRequestsByStatus(
            @PathVariable RequestStatus status) {

        return ResponseEntity.ok(
                bloodRequestService.getRequestsByStatus(
                        status
                )
        );
    }


    // ==========================================================
    // GET REQUESTS BY BLOOD GROUP
    // ==========================================================

    @GetMapping("/bloodgroup/{bloodGroup}")
    public ResponseEntity<List<BloodRequest>>
    getRequestsByBloodGroup(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                bloodRequestService.getRequestsByBloodGroup(
                        bloodGroup
                )
        );
    }


    // ==========================================================
    // GET REQUESTS BY HOSPITAL
    // ==========================================================

    @GetMapping("/hospital/{hospitalId}")
    public ResponseEntity<List<BloodRequest>>
    getRequestsByHospital(
            @PathVariable @Positive Long hospitalId) {

        return ResponseEntity.ok(
                bloodRequestService.getRequestsByHospital(
                        hospitalId
                )
        );
    }


    // ==========================================================
    // GET REQUESTS BY REQUIRED DATE
    // ==========================================================

    @GetMapping("/date/{requiredDate}")
    public ResponseEntity<List<BloodRequest>>
    getRequestsByRequiredDate(
            @PathVariable LocalDate requiredDate) {

        return ResponseEntity.ok(
                bloodRequestService.getRequestsByRequiredDate(
                        requiredDate
                )
        );
    }


    // ==========================================================
    // GET REQUESTS BY BLOOD GROUP + STATUS
    // ==========================================================

    @GetMapping(
            "/bloodgroup/{bloodGroup}/status/{status}"
    )
    public ResponseEntity<List<BloodRequest>>
    getRequestsByBloodGroupAndStatus(
            @PathVariable BloodGroup bloodGroup,
            @PathVariable RequestStatus status) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getRequestsByBloodGroupAndStatus(
                                bloodGroup,
                                status
                        )
        );
    }


    // ==========================================================
    // GET REQUESTS BY HOSPITAL + STATUS
    // ==========================================================

    @GetMapping(
            "/hospital/{hospitalId}/status/{status}"
    )
    public ResponseEntity<List<BloodRequest>>
    getRequestsByHospitalAndStatus(
            @PathVariable @Positive Long hospitalId,
            @PathVariable RequestStatus status) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getRequestsByHospitalAndStatus(
                                hospitalId,
                                status
                        )
        );
    }


    // ==========================================================
    // FULFILL BLOOD REQUEST
    // ==========================================================

    @PutMapping("/{id}/fulfill")
    public ResponseEntity<BloodRequest>
    fulfillRequest(
            @PathVariable @Positive Long id) {

        return ResponseEntity.ok(
                bloodRequestService.fulfillRequest(id)
        );
    }


    // ==========================================================
    // COMPLETE BLOOD REQUEST
    // ==========================================================

    @PutMapping("/{id}/complete")
    public ResponseEntity<BloodRequest>
    completeRequest(
            @PathVariable @Positive Long id) {

        return ResponseEntity.ok(
                bloodRequestService.completeRequest(id)
        );
    }


    // ==========================================================
    // CANCEL BLOOD REQUEST
    // ==========================================================

    @PutMapping("/{id}/cancel")
    public ResponseEntity<BloodRequest>
    cancelRequest(
            @PathVariable @Positive Long id) {

        return ResponseEntity.ok(
                bloodRequestService.cancelRequest(id)
        );
    }


    // ==========================================================
    // EXPIRE BLOOD REQUEST
    // ==========================================================

    @PutMapping("/{id}/expire")
    public ResponseEntity<BloodRequest>
    expireRequest(
            @PathVariable @Positive Long id) {

        return ResponseEntity.ok(
                bloodRequestService.expireRequest(id)
        );
    }


    // ==========================================================
    // ==========================================================
    // BLOOD BANK REQUEST MANAGEMENT
    // ==========================================================
    // ==========================================================


    // ==========================================================
    // GET ALL ACTIVE REQUESTS FOR BLOOD BANK
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}")
    public ResponseEntity<List<BloodBankRequestResponse>>
    getBloodBankRequests(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getBloodBankRequests(
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // GET PENDING REQUESTS FOR BLOOD BANK
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}/pending")
    public ResponseEntity<List<BloodBankRequestResponse>>
    getPendingBloodBankRequests(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getPendingBloodBankRequests(
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // GET BLOOD BANK REQUESTS BY STATUS
    // ==========================================================

    @GetMapping(
            "/blood-bank/{bloodBankId}/status/{status}"
    )
    public ResponseEntity<List<BloodBankRequestResponse>>
    getBloodBankRequestsByStatus(
            @PathVariable @Positive Long bloodBankId,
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
    // GET SINGLE REQUEST FOR BLOOD BANK
    // ==========================================================

    @GetMapping(
            "/blood-bank/{bloodBankId}/request/{requestId}"
    )
    public ResponseEntity<BloodBankRequestResponse>
    getBloodBankRequestById(
            @PathVariable @Positive Long bloodBankId,
            @PathVariable @Positive Long requestId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .getBloodBankRequestById(
                                requestId,
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // BLOOD BANK - APPROVE REQUEST
    // ==========================================================

    @PutMapping(
            "/blood-bank/{bloodBankId}/request/{requestId}/approve"
    )
    public ResponseEntity<BloodRequest>
    approveRequest(
            @PathVariable @Positive Long bloodBankId,
            @PathVariable @Positive Long requestId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .approveRequest(
                                requestId,
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // BLOOD BANK - REJECT REQUEST
    // ==========================================================

    @PutMapping(
            "/blood-bank/{bloodBankId}/request/{requestId}/reject"
    )
    public ResponseEntity<BloodRequest>
    rejectRequest(
            @PathVariable @Positive Long bloodBankId,
            @PathVariable @Positive Long requestId) {

        return ResponseEntity.ok(
                bloodRequestService
                        .rejectRequest(
                                requestId,
                                bloodBankId
                        )
        );
    }
}