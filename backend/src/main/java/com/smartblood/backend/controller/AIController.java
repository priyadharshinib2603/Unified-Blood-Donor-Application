package com.smartblood.backend.controller;

import com.smartblood.backend.ai.decision.DecisionResult;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.service.ai.AIRecommendationService;
import com.smartblood.backend.service.bloodbank.BloodRequestService;

import lombok.RequiredArgsConstructor;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/ai")
@RequiredArgsConstructor
public class AIController {

    // ==========================================================
    // SERVICES
    // ==========================================================

    private final AIRecommendationService
            aiRecommendationService;

    private final BloodRequestService
            bloodRequestService;


    // ==========================================================
    // AI DONOR RECOMMENDATION
    // ==========================================================
    //
    // General/internal AI endpoint.
    //
    // Hospital Flutter should use:
    //
    // GET
    // /api/hospitals/my-blood-requests/{id}/ai-recommendations
    //
    // ==========================================================

    @PostMapping("/recommend/{requestId}")
    public ResponseEntity<DecisionResult>
    recommendDonors(
            @PathVariable Long requestId) {

        BloodRequest request =
                bloodRequestService
                        .getRequestById(
                                requestId
                        );


        DecisionResult result =
                aiRecommendationService
                        .recommendDonors(
                                request
                        );


        return ResponseEntity.ok(
                result
        );
    }
}