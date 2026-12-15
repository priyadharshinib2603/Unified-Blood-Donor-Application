package com.smartblood.backend.ai.location;

import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.util.DistanceUtil;
import org.springframework.stereotype.Component;

import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

@Component
public class GeoMatchingEngine {

    /**
     * Finds all donors within the given search radius.
     */
    public List<GeoMatchResult> findNearbyDonors(
            List<Donor> donors,
            double patientLatitude,
            double patientLongitude,
            double radiusKm) {

        if (donors == null || donors.isEmpty()) {
            return List.of();
        }

        return donors.stream()

                // Only active donors
                .filter(donor -> Boolean.TRUE.equals(donor.getActive()))

                // Only available donors
                .filter(donor -> Boolean.TRUE.equals(donor.getAvailable()))

                // Only eligible donors
                .filter(donor -> Boolean.TRUE.equals(donor.getEligible()))

                // Latitude available
                .filter(donor -> donor.getLatitude() != null)

                // Longitude available
                .filter(donor -> donor.getLongitude() != null)

                // Calculate distance
                .map(donor -> {

                    double distance =
                            DistanceUtil.calculateDistance(
                                    patientLatitude,
                                    patientLongitude,
                                    donor.getLatitude(),
                                    donor.getLongitude());

                    return new GeoMatchResult(
                            donor,
                            distance,
                            distance <= radiusKm
                    );
                })

                // Inside radius only
                .filter(GeoMatchResult::isWithinRadius)

                // Nearest first
                .sorted(Comparator.comparingDouble(
                        GeoMatchResult::getDistance))

                .collect(Collectors.toList());
    }
}