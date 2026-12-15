package com.smartblood.backend.ai.ranking;

import com.smartblood.backend.ai.location.GeoMatchResult;
import com.smartblood.backend.entity.donor.Donor;
import org.springframework.stereotype.Component;

import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

@Component
public class RankingEngine {

    public List<RankingResult> rankDonors(List<GeoMatchResult> geoResults) {

        return geoResults.stream()

                .map(result -> {

                    Donor donor = result.getDonor();

                    double score = calculateScore(
                            donor,
                            result.getDistance());

                    return new RankingResult(
                            donor,
                            score
                    );

                })

                .sorted(Comparator.comparingDouble(
                        RankingResult::getScore).reversed())

                .collect(Collectors.toList());
    }

    private double calculateScore(
            Donor donor,
            double distance) {

        double reliabilityScore =
                donor.getReliabilityScore()
                        * RankingConstants.RELIABILITY_WEIGHT;

        double responseScore =
                donor.getResponseRate()
                        * RankingConstants.RESPONSE_RATE_WEIGHT;

        double distanceScore =
                ((RankingConstants.MAX_DISTANCE_KM - distance)
                        / RankingConstants.MAX_DISTANCE_KM)
                        * 100
                        * RankingConstants.DISTANCE_WEIGHT;

        double donationScore = 0;

        if (donor.getTotalDonations() > 0) {

            donationScore =
                    ((double) donor.getSuccessfulDonations()
                            / donor.getTotalDonations())
                            * 100
                            * RankingConstants.DONATION_WEIGHT;
        }

        double emergencyScore =
                donor.getEmergencyResponses()
                        * RankingConstants.EMERGENCY_WEIGHT;

        return reliabilityScore
                + responseScore
                + distanceScore
                + donationScore
                + emergencyScore;
    }
}