package com.smartblood.backend.controller.hospital;

import com.smartblood.backend.dto.hospital.request.CreateBloodRequest;
import com.smartblood.backend.dto.hospital.response.AIRecommendationResponse;
import com.smartblood.backend.dto.hospital.response.HospitalBloodRequestResponse;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.service.hospital.HospitalBloodRequestService;

import lombok.RequiredArgsConstructor;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;

import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/hospitals")
@RequiredArgsConstructor
public class HospitalBloodRequestController {

    private final HospitalBloodRequestService hospitalBloodRequestService;


    // ==========================================================
    // CURRENT USER EMAIL
    // ==========================================================

    private String getCurrentUserEmail() {

        Authentication authentication =
                SecurityContextHolder
                        .getContext()
                        .getAuthentication();

        if (authentication == null ||
                authentication.getName() == null ||
                authentication.getName().isBlank()) {

            throw new IllegalStateException(
                    "Authenticated hospital user not found."
            );
        }

        return authentication.getName();
    }


    // ==========================================================
    // CREATE BLOOD REQUEST
    // ==========================================================

    @PostMapping("/my-blood-requests")
    public ResponseEntity<HospitalBloodRequestResponse>
    createBloodRequest(
            @RequestBody CreateBloodRequest request) {

        String email = getCurrentUserEmail();

        BloodRequest savedRequest =
                hospitalBloodRequestService.createBloodRequest(
                        email,
                        request
                );

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(
                        new HospitalBloodRequestResponse(
                                savedRequest
                        )
                );
    }


    // ==========================================================
    // GET MY BLOOD REQUESTS
    // ==========================================================

    @GetMapping("/my-blood-requests")
    public ResponseEntity<List<HospitalBloodRequestResponse>>
    getMyBloodRequests() {

        String email = getCurrentUserEmail();

        List<HospitalBloodRequestResponse> requests =
                hospitalBloodRequestService.getMyBloodRequests(
                        email
                );

        return ResponseEntity.ok(requests);
    }


    // ==========================================================
    // GET SINGLE BLOOD REQUEST
    // ==========================================================

    @GetMapping("/my-blood-requests/{requestId}")
    public ResponseEntity<HospitalBloodRequestResponse>
    getMyBloodRequest(
            @PathVariable Long requestId) {

        String email = getCurrentUserEmail();

        HospitalBloodRequestResponse response =
                hospitalBloodRequestService.getMyBloodRequest(
                        email,
                        requestId
                );

        return ResponseEntity.ok(response);
    }


    // ==========================================================
    // GET AI RECOMMENDATIONS
    // ==========================================================

    @GetMapping(
            "/my-blood-requests/{requestId}/ai-recommendations"
    )
    public ResponseEntity<AIRecommendationResponse>
    getAIRecommendations(
            @PathVariable Long requestId) {

        String email = getCurrentUserEmail();

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "AI RECOMMENDATION REQUEST"
        );

        System.out.println(
                "Hospital Email: " + email
        );

        System.out.println(
                "Request ID: " + requestId
        );

        System.out.println(
                "=========================================="
        );

        AIRecommendationResponse response =
                hospitalBloodRequestService
                        .getAIRecommendations(
                                email,
                                requestId
                        );

        return ResponseEntity.ok(response);
    }
}