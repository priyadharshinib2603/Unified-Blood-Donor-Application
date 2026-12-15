package com.smartblood.backend.ai.decision;

import com.smartblood.backend.ai.compatibility.CompatibilityEngine;
import com.smartblood.backend.ai.eligibility.EligibilityEngine;
import com.smartblood.backend.ai.explainable.ExplainableEngine;
import com.smartblood.backend.ai.explainable.ExplanationResult;
import com.smartblood.backend.ai.location.GeoMatchResult;
import com.smartblood.backend.ai.location.GeoMatchingEngine;
import com.smartblood.backend.ai.priority.PriorityEngine;
import com.smartblood.backend.ai.priority.PriorityResult;
import com.smartblood.backend.ai.ranking.RankingEngine;
import com.smartblood.backend.ai.ranking.RankingResult;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.entity.hospital.Hospital;

import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Component
public class DecisionEngine {

    private final CompatibilityEngine compatibilityEngine;
    private final EligibilityEngine eligibilityEngine;
    private final GeoMatchingEngine geoMatchingEngine;
    private final RankingEngine rankingEngine;
    private final PriorityEngine priorityEngine;
    private final ExplainableEngine explainableEngine;


    // ==========================================
    // Constructor
    // ==========================================

    public DecisionEngine(
            CompatibilityEngine compatibilityEngine,
            EligibilityEngine eligibilityEngine,
            GeoMatchingEngine geoMatchingEngine,
            RankingEngine rankingEngine,
            PriorityEngine priorityEngine,
            ExplainableEngine explainableEngine) {

        this.compatibilityEngine = compatibilityEngine;
        this.eligibilityEngine = eligibilityEngine;
        this.geoMatchingEngine = geoMatchingEngine;
        this.rankingEngine = rankingEngine;
        this.priorityEngine = priorityEngine;
        this.explainableEngine = explainableEngine;
    }


    // ==========================================
    // AI DECISION ENGINE
    // ==========================================

    public DecisionResult makeDecision(
            BloodRequest request,
            List<Donor> donors) {

        // ==========================================
        // Step 1 - Calculate Priority
        // ==========================================

        PriorityResult priority =
                priorityEngine.calculatePriority(request);


        // ==========================================
        // Step 2 - Get Hospital Information
        // ==========================================

        Hospital hospital =
                request.getHospital();


        if (hospital == null) {

            return new DecisionResult(
                    priority,
                    new ArrayList<>(),
                    new ArrayList<>(),
                    "Hospital information not available"
            );
        }


        // ==========================================
        // Step 3 - Get Hospital Location
        // ==========================================

        Double hospitalLatitude =
                hospital.getLatitude();

        Double hospitalLongitude =
                hospital.getLongitude();


        // ==========================================
        // Validate Hospital Location
        // ==========================================

        if (hospitalLatitude == null ||
                hospitalLongitude == null) {

            return new DecisionResult(
                    priority,
                    new ArrayList<>(),
                    new ArrayList<>(),
                    "Hospital location not available"
            );
        }


        // ==========================================
        // Step 4 - Compatibility + Eligibility
        // ==========================================

        List<Donor> filteredDonors =
                donors.stream()

                        // ----------------------------------
                        // Blood Group Compatibility
                        // ----------------------------------

                        .filter(donor ->
                                compatibilityEngine.isCompatible(
                                        donor.getBloodGroup(),
                                        request.getBloodGroup()
                                )
                        )

                        // ----------------------------------
                        // Donor Eligibility
                        // ----------------------------------

                        .filter(
                                eligibilityEngine::isEligible
                        )

                        .collect(Collectors.toList());


        // ==========================================
        // Step 5 - Geographic Matching
        // ==========================================

        double searchRadius =
                request.getSearchRadiusKm() != null
                        ? request.getSearchRadiusKm()
                        : 25.0;


        List<GeoMatchResult> nearbyDonors =
                geoMatchingEngine.findNearbyDonors(
                        filteredDonors,
                        hospitalLatitude,
                        hospitalLongitude,
                        searchRadius
                );


        // ==========================================
        // Step 6 - Donor Ranking
        // ==========================================

        List<RankingResult> rankedDonors =
                rankingEngine.rankDonors(
                        nearbyDonors
                );


        // ==========================================
        // Step 7 - Keep Top Recommendations
        // ==========================================

        List<RankingResult> topDonors =
                rankedDonors.stream()

                        .filter(r ->
                                r.getScore() >=
                                        DecisionConstants
                                                .MINIMUM_SCORE
                        )

                        .limit(
                                DecisionConstants
                                        .MAX_RECOMMENDED_DONORS
                        )

                        .collect(Collectors.toList());


        // ==========================================
        // Step 8 - Explainable AI
        // ==========================================

        List<ExplanationResult> explanations =
                new ArrayList<>();


        for (RankingResult ranking :
                topDonors) {

            GeoMatchResult geo =
                    nearbyDonors.stream()

                            .filter(g ->
                                    g.getDonor()
                                            .getId()
                                            .equals(
                                                    ranking
                                                            .getDonor()
                                                            .getId()
                                            )
                            )

                            .findFirst()

                            .orElse(null);


            if (geo != null) {

                explanations.add(

                        explainableEngine
                                .generateExplanation(
                                        ranking.getDonor(),
                                        ranking.getScore(),
                                        geo.getDistance()
                                )
                );
            }
        }


        // ==========================================
        // Step 9 - Final Decision
        // ==========================================

        String decision;


        if (topDonors.isEmpty()) {

            decision =
                    "No suitable donors found";

        } else {

            decision =
                    "Recommended "
                            + topDonors.size()
                            + " donors";
        }


        // ==========================================
        // Step 10 - Return AI Decision
        // ==========================================

        return new DecisionResult(
                priority,
                topDonors,
                explanations,
                decision
        );
    }
}