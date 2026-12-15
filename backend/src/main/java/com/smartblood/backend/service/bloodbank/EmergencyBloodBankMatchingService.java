package com.smartblood.backend.service.bloodbank;

import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.bloodbank.BloodInventory;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.entity.hospital.Hospital;

import com.smartblood.backend.repository.bloodbank.BloodBankRepository;
import com.smartblood.backend.repository.bloodbank.BloodInventoryRepository;

import com.smartblood.backend.enums.donor.BloodGroup;

import org.springframework.stereotype.Service;

import java.util.Comparator;
import java.util.List;
import java.util.Optional;


/**
 * ==========================================================
 * EMERGENCY BLOOD BANK MATCHING SERVICE
 * ==========================================================
 *
 * Purpose:
 *
 * When a Hospital creates an emergency blood request,
 * this service checks Blood Bank inventory FIRST.
 *
 * Flow:
 *
 * Hospital
 *    ↓
 * Blood Request
 *    ↓
 * Check Blood Bank Inventory
 *    ↓
 * Find Blood Banks having sufficient blood
 *    ↓
 * Calculate distance from Hospital
 *    ↓
 * Select nearest Blood Bank
 *
 * If no suitable Blood Bank is found,
 * HospitalBloodRequestService will continue
 * with the existing Donor Search flow.
 *
 * IMPORTANT:
 *
 * This service ONLY checks availability.
 * It does NOT reserve inventory.
 *
 * Inventory reservation will happen later when
 * the Blood Bank accepts/fulfills the request.
 *
 * ==========================================================
 */

@Service
public class EmergencyBloodBankMatchingService {


    // ==========================================================
    // DEPENDENCIES
    // ==========================================================

    private final BloodBankRepository bloodBankRepository;

    private final BloodInventoryRepository bloodInventoryRepository;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public EmergencyBloodBankMatchingService(
            BloodBankRepository bloodBankRepository,
            BloodInventoryRepository bloodInventoryRepository) {

        this.bloodBankRepository =
                bloodBankRepository;

        this.bloodInventoryRepository =
                bloodInventoryRepository;
    }


    // ==========================================================
    // FIND NEAREST AVAILABLE BLOOD BANK
    // ==========================================================
    //
    // Returns the nearest active Blood Bank which:
    //
    // 1. Has the requested blood group
    // 2. Has sufficient available units
    // 3. Is active
    //
    // ==========================================================

    public Optional<BloodBank>
    findNearestAvailableBloodBank(
            BloodRequest bloodRequest) {

        // ======================================================
        // VALIDATE REQUEST
        // ======================================================

        if (bloodRequest == null) {

            return Optional.empty();
        }


        // ======================================================
        // GET HOSPITAL
        // ======================================================

        Hospital hospital =
                bloodRequest.getHospital();

        if (hospital == null) {

            return Optional.empty();
        }


        // ======================================================
        // GET HOSPITAL LOCATION
        // ======================================================

        Double hospitalLatitude =
                hospital.getLatitude();

        Double hospitalLongitude =
                hospital.getLongitude();

        if (hospitalLatitude == null ||
                hospitalLongitude == null) {

            return Optional.empty();
        }


        // ======================================================
        // GET BLOOD REQUIREMENT
        // ======================================================

        BloodGroup bloodGroup =
                bloodRequest.getBloodGroup();

        Integer requiredUnits =
                bloodRequest.getUnitsRequired();

        if (bloodGroup == null ||
                requiredUnits == null ||
                requiredUnits <= 0) {

            return Optional.empty();
        }


        // ======================================================
        // GET ACTIVE BLOOD BANKS
        // ======================================================

        List<BloodBank> bloodBanks =
                bloodBankRepository
                        .findByActive(true);


        if (bloodBanks == null ||
                bloodBanks.isEmpty()) {

            return Optional.empty();
        }


        // ======================================================
        // FIND SUITABLE BLOOD BANKS
        // ======================================================
// ======================================================
// MAXIMUM BLOOD BANK SEARCH RADIUS
// ======================================================

        final double MAX_DISTANCE_KM = 15.0;


// ======================================================
// FIND NEAREST BLOOD BANK WITHIN 15 KM
// ======================================================

        return bloodBanks.stream()

                // ------------------------------------------------
                // Blood Bank must have location
                // ------------------------------------------------

                .filter(
                        bloodBank ->
                                bloodBank.getLatitude() != null &&
                                        bloodBank.getLongitude() != null
                )

                // ------------------------------------------------
                // Blood Bank must be within 15 KM
                // ------------------------------------------------

                .filter(
                        bloodBank -> {

                            double distance =
                                    calculateDistanceKm(
                                            hospitalLatitude,
                                            hospitalLongitude,
                                            bloodBank.getLatitude(),
                                            bloodBank.getLongitude()
                                    );

                            return distance <= MAX_DISTANCE_KM;
                        }
                )

                // ------------------------------------------------
                // Blood Bank must have sufficient inventory
                // ------------------------------------------------

                .filter(
                        bloodBank ->
                                hasSufficientInventory(
                                        bloodBank.getId(),
                                        bloodGroup,
                                        requiredUnits
                                )
                )

                // ------------------------------------------------
                // Select nearest suitable Blood Bank
                // ------------------------------------------------

                .min(
                        Comparator.comparingDouble(
                                bloodBank ->
                                        calculateDistanceKm(
                                                hospitalLatitude,
                                                hospitalLongitude,
                                                bloodBank.getLatitude(),
                                                bloodBank.getLongitude()
                                        )
                        )
                );
    }


    // ==========================================================
    // CHECK WHETHER BLOOD BANK HAS SUFFICIENT INVENTORY
    // ==========================================================

    public boolean hasSufficientInventory(
            Long bloodBankId,
            BloodGroup bloodGroup,
            Integer requiredUnits) {

        // ======================================================
        // VALIDATION
        // ======================================================

        if (bloodBankId == null ||
                bloodGroup == null ||
                requiredUnits == null ||
                requiredUnits <= 0) {

            return false;
        }


        // ======================================================
        // FIND INVENTORY
        // ======================================================

        Optional<BloodInventory> inventory =
                bloodInventoryRepository
                        .findByBloodBank_IdAndBloodGroupAndActive(
                                bloodBankId,
                                bloodGroup,
                                true
                        );


        // ======================================================
        // NO INVENTORY RECORD
        // ======================================================

        if (inventory.isEmpty()) {

            return false;
        }


        // ======================================================
        // CHECK AVAILABLE UNITS
        // ======================================================

        Integer availableUnits =
                inventory
                        .get()
                        .getAvailableUnits();


        if (availableUnits == null) {

            return false;
        }


        return availableUnits >= requiredUnits;
    }


    // ==========================================================
    // GET DISTANCE BETWEEN HOSPITAL AND BLOOD BANK
    // ==========================================================

    public double getDistanceFromHospital(
            BloodRequest bloodRequest,
            BloodBank bloodBank) {

        if (bloodRequest == null ||
                bloodRequest.getHospital() == null ||
                bloodBank == null) {

            return Double.MAX_VALUE;
        }


        Hospital hospital =
                bloodRequest.getHospital();


        if (hospital.getLatitude() == null ||
                hospital.getLongitude() == null ||
                bloodBank.getLatitude() == null ||
                bloodBank.getLongitude() == null) {

            return Double.MAX_VALUE;
        }


        return calculateDistanceKm(
                hospital.getLatitude(),
                hospital.getLongitude(),
                bloodBank.getLatitude(),
                bloodBank.getLongitude()
        );
    }


    // ==========================================================
    // HAVERSINE DISTANCE CALCULATION
    // ==========================================================
    //
    // Calculates the approximate distance in kilometres
    // between two GPS coordinates.
    //
    // ==========================================================

    private double calculateDistanceKm(
            double latitude1,
            double longitude1,
            double latitude2,
            double longitude2) {

        final double EARTH_RADIUS_KM =
                6371.0;


        // Convert degrees to radians

        double lat1 =
                Math.toRadians(latitude1);

        double lat2 =
                Math.toRadians(latitude2);

        double deltaLatitude =
                Math.toRadians(
                        latitude2 - latitude1
                );

        double deltaLongitude =
                Math.toRadians(
                        longitude2 - longitude1
                );


        // Haversine formula

        double a =
                Math.sin(
                        deltaLatitude / 2
                ) *
                        Math.sin(
                                deltaLatitude / 2
                        )
                        +
                        Math.cos(lat1) *
                                Math.cos(lat2) *
                                Math.sin(
                                        deltaLongitude / 2
                                ) *
                                Math.sin(
                                        deltaLongitude / 2
                                );


        double c =
                2 *
                        Math.atan2(
                                Math.sqrt(a),
                                Math.sqrt(1 - a)
                        );


        return EARTH_RADIUS_KM * c;
    }
}