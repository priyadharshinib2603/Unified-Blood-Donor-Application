package com.smartblood.backend.dto.hospital.response;

import com.smartblood.backend.ai.decision.DecisionResult;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
public class AIRecommendationResponse {

    // ==========================================================
    // AI DECISION RESULT
    // ==========================================================

    private DecisionResult decision;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public AIRecommendationResponse(
            DecisionResult decision) {

        this.decision = decision;
    }
}