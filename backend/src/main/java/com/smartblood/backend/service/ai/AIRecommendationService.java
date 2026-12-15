package com.smartblood.backend.service.ai;

import com.smartblood.backend.ai.decision.DecisionEngine;
import com.smartblood.backend.ai.decision.DecisionResult;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.repository.donor.DonorRepository;

import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;

@Service
public class AIRecommendationService {

    // ==========================================================
    // DEPENDENCIES
    // ==========================================================

    private final DecisionEngine decisionEngine;

    private final DonorRepository donorRepository;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public AIRecommendationService(
            DecisionEngine decisionEngine,
            DonorRepository donorRepository) {

        this.decisionEngine =
                decisionEngine;

        this.donorRepository =
                donorRepository;
    }


    // ==========================================================
    // RECOMMEND DONORS
    // ==========================================================

    public DecisionResult recommendDonors(
            BloodRequest request) {

        // ======================================================
        // VALIDATE REQUEST
        // ======================================================

        if (request == null) {

            throw new IllegalArgumentException(
                    "Blood request cannot be null."
            );
        }


        // ======================================================
        // FIND ACTIVE + ELIGIBLE + AVAILABLE DONORS
        // ======================================================

        List<Donor> donors =
                donorRepository
                        .findByActiveAndEligibleAndAvailable(
                                true,
                                true,
                                true
                        );


        // ======================================================
        // SAFETY
        // ======================================================

        if (donors == null) {

            donors =
                    Collections.emptyList();
        }


        // ======================================================
        // RUN DECISION ENGINE
        // ======================================================

        return decisionEngine.makeDecision(
                request,
                donors
        );
    }
}