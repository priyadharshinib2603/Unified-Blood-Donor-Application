package com.smartblood.backend.ai.priority;

import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.enums.PatientCondition;
import com.smartblood.backend.enums.common.UrgencyLevel;

import org.springframework.stereotype.Component;

import java.time.Duration;
import java.time.LocalDateTime;

@Component
public class PriorityEngine {

    // ==========================================
    // Calculate Overall Priority
    // ==========================================

    public PriorityResult calculatePriority(
            BloodRequest request) {

        double score = 0;

        // ==========================================
        // Patient Condition
        // ==========================================

        score += calculatePatientConditionScore(
                request
        );

        // ==========================================
        // Urgency Level
        // ==========================================

        score += calculateUrgencyScore(
                request
        );

        // ==========================================
        // Time Remaining
        // ==========================================

        score += calculateTimeScore(
                request
        );

        // ==========================================
        // Units Required
        // ==========================================

        score += calculateUnitsScore(
                request
        );

        // ==========================================
        // Final AI Decision
        // ==========================================

        String decision =
                determineDecision(score);

        // ==========================================
        // Return Priority Result
        // ==========================================

        return new PriorityResult(
                request,
                score,
                decision
        );
    }


    // ==========================================
    // Patient Condition Score
    // ==========================================

    private double calculatePatientConditionScore(
            BloodRequest request) {

        PatientCondition condition =
                request.getPatientCondition();

        if (condition == null) {
            return 0;
        }

        double value = switch (condition) {

            case CRITICAL -> 100;

            case ICU -> 90;

            case SERIOUS -> 80;

            case STABLE -> 50;
        };

        return value *
                PriorityConstants.PATIENT_CONDITION_WEIGHT;
    }


    // ==========================================
    // Urgency Level Score
    // ==========================================

    private double calculateUrgencyScore(
            BloodRequest request) {

        UrgencyLevel urgency =
                request.getUrgencyLevel();

        if (urgency == null) {
            return 0;
        }

        double value = switch (urgency) {

            case CRITICAL -> 100;

            case HIGH -> 80;

            case MEDIUM -> 60;

            case LOW -> 30;
        };

        return value *
                PriorityConstants.URGENCY_LEVEL_WEIGHT;
    }


    // ==========================================
    // Time Remaining Score
    // ==========================================

    private double calculateTimeScore(
            BloodRequest request) {

        if (request.getRequiredBefore() == null) {
            return 0;
        }

        long hours = Duration.between(
                LocalDateTime.now(),
                request.getRequiredBefore()
        ).toHours();

        double value;

        if (hours <=
                PriorityConstants.CRITICAL_HOURS) {

            value = 100;

        } else if (hours <=
                PriorityConstants.HIGH_HOURS) {

            value = 80;

        } else if (hours <=
                PriorityConstants.MEDIUM_HOURS) {

            value = 60;

        } else {

            value = 30;
        }

        return value *
                PriorityConstants.TIME_REMAINING_WEIGHT;
    }


    // ==========================================
    // Units Required Score
    // ==========================================

    private double calculateUnitsScore(
            BloodRequest request) {

        Integer units =
                request.getUnitsRequired();

        if (units == null || units <= 0) {
            return 0;
        }

        double value;

        if (units >= 5) {

            value = 100;

        } else if (units >= 3) {

            value = 75;

        } else if (units >= 2) {

            value = 50;

        } else {

            value = 25;
        }

        return value *
                PriorityConstants.BLOOD_UNITS_WEIGHT;
    }


    // ==========================================
    // Determine Final AI Decision
    // ==========================================

    private String determineDecision(
            double score) {

        if (score >= 85) {

            return "CRITICAL";
        }

        if (score >= 70) {

            return "HIGH";
        }

        if (score >= 50) {

            return "MEDIUM";
        }

        return "LOW";
    }
}