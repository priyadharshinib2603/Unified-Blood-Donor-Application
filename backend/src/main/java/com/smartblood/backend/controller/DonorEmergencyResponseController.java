package com.smartblood.backend.controller;

import com.smartblood.backend.entity.donor.DonorEmergencyResponse;
import com.smartblood.backend.service.donor.DonorEmergencyResponseService;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/donor-emergency-responses")
@CrossOrigin(origins = "*")
public class DonorEmergencyResponseController {

    // ==========================================================
    // DEPENDENCY
    // ==========================================================

    private final DonorEmergencyResponseService
            donorEmergencyResponseService;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public DonorEmergencyResponseController(
            DonorEmergencyResponseService
                    donorEmergencyResponseService) {

        this.donorEmergencyResponseService =
                donorEmergencyResponseService;
    }


    // ==========================================================
    // CREATE DONOR EMERGENCY RESPONSE
    // ==========================================================
    //
    // This endpoint is called when a donor:
    //
    // ACCEPTS  -> Hospital gets ACCEPTED notification
    //
    // REJECTED -> Hospital gets DECLINED notification
    //
    // Notification creation is handled by:
    //
    // DonorEmergencyResponseService
    //
    // ==========================================================

    @PostMapping
    @PreAuthorize("hasAnyRole('DONOR', 'ADMIN')")
    public ResponseEntity<DonorEmergencyResponse>
    createResponse(
            @Valid
            @RequestBody
            DonorEmergencyResponse response) {

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "DONOR EMERGENCY RESPONSE CONTROLLER"
        );

        System.out.println(
                "POST /api/donor-emergency-responses"
        );

        if (response != null &&
                response.getDonor() != null) {

            System.out.println(
                    "Donor ID : "
                            + response.getDonor().getId()
            );
        }

        if (response != null &&
                response.getBloodRequest() != null) {

            System.out.println(
                    "Blood Request ID : "
                            + response
                            .getBloodRequest()
                            .getId()
            );
        }

        if (response != null) {

            System.out.println(
                    "Response Status : "
                            + response.getResponseStatus()
            );
        }

        System.out.println(
                "=========================================="
        );


        DonorEmergencyResponse savedResponse =
                donorEmergencyResponseService
                        .createResponse(response);


        System.out.println(
                "=========================================="
        );

        System.out.println(
                "DONOR RESPONSE CREATED SUCCESSFULLY"
        );

        System.out.println(
                "Response ID : "
                        + savedResponse.getId()
        );

        System.out.println(
                "Response Status : "
                        + savedResponse.getResponseStatus()
        );

        System.out.println(
                "=========================================="
        );


        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(savedResponse);
    }


    // ==========================================================
    // GET RESPONSE BY ID
    // ==========================================================

    @GetMapping("/{id}")
    @PreAuthorize(
            "hasAnyRole('DONOR', 'HOSPITAL', 'ADMIN')"
    )
    public ResponseEntity<DonorEmergencyResponse>
    getResponseById(
            @PathVariable
            @Positive
            Long id) {

        return ResponseEntity.ok(
                donorEmergencyResponseService
                        .getResponseById(id)
        );
    }


    // ==========================================================
    // GET ALL RESPONSES
    // ==========================================================

    @GetMapping
    @PreAuthorize(
            "hasAnyRole('DONOR', 'HOSPITAL', 'ADMIN')"
    )
    public ResponseEntity<List<DonorEmergencyResponse>>
    getAllResponses() {

        return ResponseEntity.ok(
                donorEmergencyResponseService
                        .getAllResponses()
        );
    }


    // ==========================================================
    // GET RESPONSES BY EMERGENCY REQUEST
    // ==========================================================
    //
    // Used by Hospital to see donors who responded
    // to a particular emergency request.
    //
    // ==========================================================

    @GetMapping(
            "/emergency/{emergencyRequestId}"
    )
    @PreAuthorize(
            "hasAnyRole('DONOR', 'HOSPITAL', 'ADMIN')"
    )
    public ResponseEntity<List<DonorEmergencyResponse>>
    getResponsesByEmergencyRequest(
            @PathVariable
            @Positive
            Long emergencyRequestId) {

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "GET EMERGENCY RESPONSES"
        );

        System.out.println(
                "Emergency Request ID : "
                        + emergencyRequestId
        );

        System.out.println(
                "=========================================="
        );


        List<DonorEmergencyResponse> responses =
                donorEmergencyResponseService
                        .getResponsesByEmergencyRequest(
                                emergencyRequestId
                        );


        System.out.println(
                "Responses Found : "
                        + responses.size()
        );


        return ResponseEntity.ok(
                responses
        );
    }


    // ==========================================================
    // GET RESPONSES BY DONOR
    // ==========================================================

    @GetMapping(
            "/donor/{donorId}"
    )
    @PreAuthorize(
            "hasAnyRole('DONOR', 'ADMIN')"
    )
    public ResponseEntity<List<DonorEmergencyResponse>>
    getResponsesByDonor(
            @PathVariable
            @Positive
            Long donorId) {

        return ResponseEntity.ok(
                donorEmergencyResponseService
                        .getResponsesByDonor(donorId)
        );
    }


    // ==========================================================
    // UPDATE RESPONSE
    // ==========================================================
    //
    // NOTE:
    // Normally a donor should create a response only once.
    //
    // The service already prevents duplicate responses.
    //
    // ==========================================================

    @PutMapping("/{id}")
    @PreAuthorize(
            "hasAnyRole('DONOR', 'ADMIN')"
    )
    public ResponseEntity<DonorEmergencyResponse>
    updateResponse(

            @PathVariable
            @Positive
            Long id,

            @Valid
            @RequestBody
            DonorEmergencyResponse response) {

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "UPDATE DONOR EMERGENCY RESPONSE"
        );

        System.out.println(
                "Response ID : " + id
        );

        System.out.println(
                "New Status : "
                        + response.getResponseStatus()
        );

        System.out.println(
                "=========================================="
        );


        DonorEmergencyResponse updatedResponse =
                donorEmergencyResponseService
                        .updateResponse(
                                id,
                                response
                        );


        return ResponseEntity.ok(
                updatedResponse
        );
    }


    // ==========================================================
    // DELETE RESPONSE
    // ==========================================================

    @DeleteMapping("/{id}")
    @PreAuthorize(
            "hasAnyRole('DONOR', 'ADMIN')"
    )
    public ResponseEntity<String>
    deleteResponse(
            @PathVariable
            @Positive
            Long id) {

        donorEmergencyResponseService
                .deleteResponse(id);

        return ResponseEntity.ok(
                "Donor emergency response deleted successfully."
        );
    }
}