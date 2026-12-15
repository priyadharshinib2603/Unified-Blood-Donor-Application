package com.smartblood.backend.service.donor;

import com.smartblood.backend.dto.common.DonorDistanceDTO;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.exception.ResourceNotFoundException;
import com.smartblood.backend.repository.donor.DonorRepository;
import com.smartblood.backend.util.DistanceUtil;

import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class DonorService {

    // ==========================================
    // Constants
    // ==========================================

    private static final int MIN_DONATION_GAP_DAYS = 56;

    // ==========================================
    // Repository
    // ==========================================

    private final DonorRepository donorRepository;

    // ==========================================
    // Constructor
    // ==========================================

    public DonorService(
            DonorRepository donorRepository) {

        this.donorRepository = donorRepository;
    }

    // ==========================================
    // ELIGIBILITY CHECK
    // ==========================================

    public boolean checkEligibility(Donor donor) {

        // ------------------------------------------
        // Age
        // ------------------------------------------

        if (donor.getAge() < 18 ||
                donor.getAge() > 65) {

            return false;
        }

        // ------------------------------------------
        // Weight
        // ------------------------------------------

        if (donor.getWeight() < 50) {

            return false;
        }

        // ------------------------------------------
        // Pregnancy
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getPregnant())) {

            return false;
        }

        // ------------------------------------------
        // Breastfeeding
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getBreastfeeding())) {

            return false;
        }

        // ------------------------------------------
        // Recent Tattoo
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getRecentTattoo())) {

            return false;
        }

        // ------------------------------------------
        // Recent Illness
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getRecentIllness())) {

            return false;
        }

        // ------------------------------------------
        // Recent Travel
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getRecentTravel())) {

            return false;
        }

        // ------------------------------------------
        // HIV
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getHivPositive())) {

            return false;
        }

        // ------------------------------------------
        // Drug Usage
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getDrugUsage())) {

            return false;
        }

        // ------------------------------------------
        // Hemoglobin
        // ------------------------------------------

        if (donor.getHemoglobinLevel() != null) {

            if ("Female".equalsIgnoreCase(
                    donor.getGender())
                    && donor.getHemoglobinLevel() < 12) {

                return false;
            }

            if ("Male".equalsIgnoreCase(
                    donor.getGender())
                    && donor.getHemoglobinLevel() < 13) {

                return false;
            }
        }

        // ------------------------------------------
        // Donation Gap
        // ------------------------------------------

        if (donor.getLastDonationDate() != null) {

            long daysSinceDonation =
                    ChronoUnit.DAYS.between(
                            donor.getLastDonationDate(),
                            LocalDate.now());

            if (daysSinceDonation <
                    MIN_DONATION_GAP_DAYS) {

                return false;
            }
        }

        return true;
    }

    // ==========================================
    // ELIGIBILITY REASON
    // ==========================================

    public String getEligibilityReason(
            Donor donor) {

        // ------------------------------------------
        // Age
        // ------------------------------------------

        if (donor.getAge() < 18 ||
                donor.getAge() > 65) {

            return "Age must be between 18 and 65 years.";
        }

        // ------------------------------------------
        // Weight
        // ------------------------------------------

        if (donor.getWeight() < 50) {

            return "Weight must be at least 50 kg.";
        }

        // ------------------------------------------
        // Pregnancy
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getPregnant())) {

            return "Pregnant donors cannot donate blood.";
        }

        // ------------------------------------------
        // Breastfeeding
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getBreastfeeding())) {

            return "Breastfeeding donors cannot donate blood.";
        }

        // ------------------------------------------
        // Recent Tattoo
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getRecentTattoo())) {

            return "Recent tattoo detected.";
        }

        // ------------------------------------------
        // Recent Illness
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getRecentIllness())) {

            return "Recent illness detected.";
        }

        // ------------------------------------------
        // Recent Travel
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getRecentTravel())) {

            return "Recent travel detected.";
        }

        // ------------------------------------------
        // HIV
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getHivPositive())) {

            return "HIV-positive donors are not eligible.";
        }

        // ------------------------------------------
        // Drug Usage
        // ------------------------------------------

        if (Boolean.TRUE.equals(
                donor.getDrugUsage())) {

            return "Drug usage detected.";
        }

        // ------------------------------------------
        // Hemoglobin
        // ------------------------------------------

        if (donor.getHemoglobinLevel() != null) {

            if ("Female".equalsIgnoreCase(
                    donor.getGender())
                    && donor.getHemoglobinLevel() < 12) {

                return "Female hemoglobin level must be at least 12 g/dL.";
            }

            if ("Male".equalsIgnoreCase(
                    donor.getGender())
                    && donor.getHemoglobinLevel() < 13) {

                return "Male hemoglobin level must be at least 13 g/dL.";
            }
        }

        // ------------------------------------------
        // Donation Gap
        // ------------------------------------------

        if (donor.getLastDonationDate() != null) {

            long daysSinceDonation =
                    ChronoUnit.DAYS.between(
                            donor.getLastDonationDate(),
                            LocalDate.now());

            if (daysSinceDonation <
                    MIN_DONATION_GAP_DAYS) {

                return "Minimum donation interval is 56 days.";
            }
        }

        return "Eligible for blood donation.";
    }

    // ==========================================
    // UPDATE ELIGIBILITY STATUS
    // ==========================================

    public void updateEligibilityStatus(
            Donor donor) {

        donor.setEligible(
                checkEligibility(donor));

        donor.setEligibilityReason(
                getEligibilityReason(donor));
    }

    // ==========================================
    // SAVE DONOR
    // ==========================================

    public Donor saveDonor(Donor donor) {

        updateEligibilityStatus(donor);

        return donorRepository.save(donor);
    }

    // ==========================================
    // GET ALL DONORS
    // ==========================================

    public List<Donor> getAllDonors() {

        return donorRepository.findAll();
    }

    // ==========================================
    // GET DONOR BY ID
    // ==========================================

    public Donor getDonorById(Long id) {

        return donorRepository.findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Donor not found with ID: " + id
                        )
                );
    }

    // ==========================================
    // UPDATE DONOR
    // ==========================================

    public Donor updateDonor(
            Long id,
            Donor updatedDonor) {

        Donor existingDonor =
                getDonorById(id);

        updatedDonor.setId(
                existingDonor.getId());

        updateEligibilityStatus(
                updatedDonor);

        return donorRepository.save(
                updatedDonor);
    }

    // ==========================================
    // DELETE DONOR
    // ==========================================

    public void deleteDonor(Long id) {

        Donor donor =
                getDonorById(id);

        donorRepository.delete(donor);
    }

    // ==========================================
    // SEARCH BY BLOOD GROUP
    // ==========================================

    public List<Donor> getDonorsByBloodGroup(
            BloodGroup bloodGroup) {

        return donorRepository
                .findByBloodGroup(bloodGroup);
    }

    // ==========================================
    // SEARCH BY CITY
    // ==========================================

    public List<Donor> getDonorsByCity(
            String city) {

        return donorRepository
                .findByCity(city);
    }

    // ==========================================
    // GET ELIGIBLE DONORS
    // ==========================================

    public List<Donor> getEligibleDonors() {

        return donorRepository
                .findByEligible(true);
    }

    // ==========================================
    // ELIGIBLE DONORS BY BLOOD GROUP
    // ==========================================

    public List<Donor>
    getEligibleDonorsByBloodGroup(
            BloodGroup bloodGroup) {

        return donorRepository
                .findByBloodGroupAndEligible(
                        bloodGroup,
                        true
                );
    }

    // ==========================================
    // ELIGIBLE DONORS BY BLOOD GROUP + CITY
    // ==========================================

    public List<Donor>
    getEligibleDonorsByBloodGroupAndCity(
            BloodGroup bloodGroup,
            String city) {

        return donorRepository
                .findByBloodGroupAndCityAndEligible(
                        bloodGroup,
                        city,
                        true
                );
    }

    // ==========================================
    // FIND NEAREST DONORS
    // ==========================================

    public List<DonorDistanceDTO>
    findNearestDonors(
            double latitude,
            double longitude) {

        return donorRepository
                .findByEligibleAndAvailable(
                        true,
                        true
                )
                .stream()

                // ----------------------------------
                // Only active donors with GPS
                // ----------------------------------

                .filter(donor ->
                        Boolean.TRUE.equals(
                                donor.getActive()
                        )
                                &&
                                donor.getLatitude() != null
                                &&
                                donor.getLongitude() != null
                )

                // ----------------------------------
                // Convert to distance DTO
                // ----------------------------------

                .map(donor ->
                        convertToDistanceDTO(
                                donor,
                                latitude,
                                longitude
                        )
                )

                // ----------------------------------
                // Nearest first
                // ----------------------------------

                .sorted(
                        Comparator.comparing(
                                DonorDistanceDTO
                                        ::getDistance
                        )
                )

                .collect(
                        Collectors.toList()
                );
    }

    // ==========================================
    // FIND DONORS WITHIN RADIUS
    // ==========================================

    public List<DonorDistanceDTO>
    findDonorsWithinRadius(
            double latitude,
            double longitude,
            double radius) {

        return donorRepository
                .findByEligibleAndAvailable(
                        true,
                        true
                )
                .stream()

                // ----------------------------------
                // Only active donors with GPS
                // ----------------------------------

                .filter(donor ->
                        Boolean.TRUE.equals(
                                donor.getActive()
                        )
                                &&
                                donor.getLatitude() != null
                                &&
                                donor.getLongitude() != null
                )

                // ----------------------------------
                // Calculate distance
                // ----------------------------------

                .map(donor ->
                        convertToDistanceDTO(
                                donor,
                                latitude,
                                longitude
                        )
                )

                // ----------------------------------
                // Radius filter
                // ----------------------------------

                .filter(dto ->
                        dto.getDistance() <= radius
                )

                // ----------------------------------
                // Nearest first
                // ----------------------------------

                .sorted(
                        Comparator.comparing(
                                DonorDistanceDTO
                                        ::getDistance
                        )
                )

                .collect(
                        Collectors.toList()
                );
    }

    // ==========================================
    // EMERGENCY DONOR SEARCH
    // ==========================================

    public List<DonorDistanceDTO>
    findEmergencyDonors(
            BloodGroup bloodGroup,
            double latitude,
            double longitude,
            double radius) {

        return donorRepository
                .findByBloodGroupAndEligibleAndAvailable(
                        bloodGroup,
                        true,
                        true
                )
                .stream()

                // ----------------------------------
                // Only active donors with GPS
                // ----------------------------------

                .filter(donor ->
                        Boolean.TRUE.equals(
                                donor.getActive()
                        )
                                &&
                                donor.getLatitude() != null
                                &&
                                donor.getLongitude() != null
                )

                // ----------------------------------
                // Calculate distance
                // ----------------------------------

                .map(donor ->
                        convertToDistanceDTO(
                                donor,
                                latitude,
                                longitude
                        )
                )

                // ----------------------------------
                // Radius filter
                // ----------------------------------

                .filter(dto ->
                        dto.getDistance() <= radius
                )

                // ----------------------------------
                // Nearest first
                // ----------------------------------

                .sorted(
                        Comparator.comparing(
                                DonorDistanceDTO
                                        ::getDistance
                        )
                )

                .collect(
                        Collectors.toList()
                );
    }

    // ==========================================
    // CONVERT DONOR TO DISTANCE DTO
    // ==========================================

    private DonorDistanceDTO convertToDistanceDTO(
            Donor donor,
            double latitude,
            double longitude) {

        // ------------------------------------------
        // Calculate distance
        // ------------------------------------------

        double distance =
                DistanceUtil.calculateDistance(
                        latitude,
                        longitude,
                        donor.getLatitude(),
                        donor.getLongitude()
                );

        // ------------------------------------------
        // Return DTO
        // ------------------------------------------

        return new DonorDistanceDTO(
                donor.getId(),
                donor.getFullName(),
                donor.getBloodGroup(),
                donor.getCity(),
                donor.getLatitude(),
                donor.getLongitude(),
                distance,
                donor.getEligible(),
                donor.getAvailable(),
                donor.getActive()
        );
    }
    // ==========================================
// GET LOGGED-IN DONOR PROFILE
// ==========================================

    public Donor getLoggedInDonorProfile(String email) {

        System.out.println("==========================================");
        System.out.println("       GET LOGGED-IN DONOR PROFILE");
        System.out.println("==========================================");
        System.out.println("JWT Email: [" + email + "]");

        Donor donor = donorRepository
                .findByUser_EmailAndActive(
                        email.trim().toLowerCase(),
                        true
                )
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Donor profile not found."
                        )
                );

        System.out.println("Donor Found: YES");
        System.out.println("Donor ID: " + donor.getId());
        System.out.println("Donor Email: " + donor.getEmail());
        System.out.println("Donor Name: " + donor.getFullName());
        System.out.println("==========================================");

        return donor;
    }


// ==========================================
// UPDATE LOGGED-IN DONOR PROFILE
// ==========================================

    public Donor updateLoggedInDonorProfile(
            String email,
            Donor updatedDonor) {

        System.out.println("==========================================");
        System.out.println("       UPDATE LOGGED-IN DONOR PROFILE");
        System.out.println("==========================================");
        System.out.println("JWT Email: [" + email + "]");

        // ------------------------------------------
        // FIND CURRENT LOGGED-IN DONOR
        // ------------------------------------------

        Donor existingDonor =
                donorRepository
                        .findByUser_EmailAndActive(
                                email.trim().toLowerCase(),
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Donor profile not found."
                                )
                        );

        System.out.println("Existing Donor ID: "
                + existingDonor.getId());

        // ------------------------------------------
        // PHONE DUPLICATE CHECK
        // ------------------------------------------

        if (updatedDonor.getPhoneNumber() != null
                && !updatedDonor.getPhoneNumber()
                .equals(existingDonor.getPhoneNumber())) {

            boolean phoneExists =
                    donorRepository.existsByPhoneNumber(
                            updatedDonor.getPhoneNumber()
                    );

            if (phoneExists) {

                throw new IllegalArgumentException(
                        "Phone number is already registered."
                );
            }
        }

        // ------------------------------------------
        // UPDATE ONLY EDITABLE FIELDS
        // ------------------------------------------

        existingDonor.setFullName(
                updatedDonor.getFullName()
        );

        existingDonor.setPhoneNumber(
                updatedDonor.getPhoneNumber()
        );

        existingDonor.setCity(
                updatedDonor.getCity()
        );

        existingDonor.setDistrict(
                updatedDonor.getDistrict()
        );

        existingDonor.setState(
                updatedDonor.getState()
        );

        existingDonor.setPincode(
                updatedDonor.getPincode()
        );

        existingDonor.setWeight(
                updatedDonor.getWeight()
        );

        existingDonor.setHemoglobinLevel(
                updatedDonor.getHemoglobinLevel()
        );

        existingDonor.setAvailable(
                updatedDonor.getAvailable()
        );

        existingDonor.setLatitude(
                updatedDonor.getLatitude()
        );

        existingDonor.setLongitude(
                updatedDonor.getLongitude()
        );

        // ------------------------------------------
        // RECALCULATE ELIGIBILITY
        // ------------------------------------------

        updateEligibilityStatus(existingDonor);

        // ------------------------------------------
        // SAVE
        // ------------------------------------------

        Donor savedDonor =
                donorRepository.save(existingDonor);

        System.out.println("Profile Updated Successfully");
        System.out.println("Donor ID: " + savedDonor.getId());
        System.out.println("Eligibility: "
                + savedDonor.getEligible());
        System.out.println("Availability: "
                + savedDonor.getAvailable());
        System.out.println("==========================================");

        return savedDonor;
    }
}