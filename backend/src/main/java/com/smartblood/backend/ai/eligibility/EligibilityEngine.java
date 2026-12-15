package com.smartblood.backend.ai.eligibility;

import com.smartblood.backend.entity.donor.Donor;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@Component
public class EligibilityEngine {

    // Minimum gap between donations (days)
    private static final int MIN_DONATION_GAP_DAYS = 56;

    public boolean isEligible(Donor donor) {

        if (donor == null) {
            return false;
        }

        // Donor account must be active
        if (!Boolean.TRUE.equals(donor.getActive())) {
            return false;
        }

        // Donor must be available
        if (!Boolean.TRUE.equals(donor.getAvailable())) {
            return false;
        }

        // AI recommendations enabled
        if (!Boolean.TRUE.equals(donor.getAiEnabled())) {
            return false;
        }

        // Age validation
        if (donor.getAge() == null ||
                donor.getAge() < 18 ||
                donor.getAge() > 65) {
            return false;
        }

        // Medical condition
        // Medical eligibility checks

        if (Boolean.TRUE.equals(donor.getPregnant())) {
            return false;
        }

        if (Boolean.TRUE.equals(donor.getBreastfeeding())) {
            return false;
        }

        if (Boolean.TRUE.equals(donor.getRecentTattoo())) {
            return false;
        }

        if (Boolean.TRUE.equals(donor.getRecentIllness())) {
            return false;
        }

        if (Boolean.TRUE.equals(donor.getRecentTravel())) {
            return false;
        }

        if (Boolean.TRUE.equals(donor.getHivPositive())) {
            return false;
        }

        if (Boolean.TRUE.equals(donor.getDrugUsage())) {
            return false;
        }
        // First-time donor
        if (donor.getLastDonationDate() == null) {
            return true;
        }

        long days =
                ChronoUnit.DAYS.between(
                        donor.getLastDonationDate(),
                        LocalDate.now()
                );

        return days >= MIN_DONATION_GAP_DAYS;
    }
}