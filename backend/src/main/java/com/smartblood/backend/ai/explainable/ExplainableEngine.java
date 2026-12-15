package com.smartblood.backend.ai.explainable;

import com.smartblood.backend.entity.donor.Donor;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

@Component
public class ExplainableEngine {

    public ExplanationResult generateExplanation(
            Donor donor,
            double finalScore,
            double distanceKm) {

        List<String> explanations = new ArrayList<>();

        // Eligibility
        if (Boolean.TRUE.equals(donor.getEligible())) {
            explanations.add(ExplanationConstants.ELIGIBLE);
        }

        // Availability
        if (Boolean.TRUE.equals(donor.getAvailable())) {
            explanations.add(ExplanationConstants.AVAILABLE);
        }

        // Distance
        explanations.add(
                ExplanationConstants.NEARBY +
                        " (" + String.format("%.2f", distanceKm) + " km)"
        );

        // Reliability
        if (donor.getReliabilityScore() >= 80) {
            explanations.add(
                    ExplanationConstants.RELIABLE +
                            " (" + donor.getReliabilityScore() + "%)"
            );
        }

        // Response Rate
        if (donor.getResponseRate() >= 80) {
            explanations.add(
                    ExplanationConstants.FAST_RESPONSE +
                            " (" + donor.getResponseRate() + "%)"
            );
        }

        // Experience
        if (donor.getSuccessfulDonations() >= 5) {
            explanations.add(
                    ExplanationConstants.EXPERIENCED +
                            " (" + donor.getSuccessfulDonations() + " successful donations)"
            );
        }

        // Emergency History
        if (donor.getEmergencyResponses() > 0) {
            explanations.add(
                    ExplanationConstants.EMERGENCY +
                            " (" + donor.getEmergencyResponses() + " emergency responses)"
            );
        }

        return new ExplanationResult(
                donor.getId(),
                donor.getFullName(),
                finalScore,
                explanations
        );
    }
}