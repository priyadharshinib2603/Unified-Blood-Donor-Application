package com.smartblood.backend.service.donor;

import com.smartblood.backend.ai.location.GeoMatchResult;
import com.smartblood.backend.ai.location.GeoMatchingEngine;

import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.entity.donor.DonorBloodRequest;

import com.smartblood.backend.enums.donor.DonorRequestRadius;
import com.smartblood.backend.enums.donor.DonorRequestStatus;

import com.smartblood.backend.repository.bloodbank.BloodRequestRepository;
import com.smartblood.backend.repository.donor.DonorBloodRequestRepository;
import com.smartblood.backend.repository.donor.DonorRepository;

import com.smartblood.backend.service.notification.NotificationService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Service
public class DonorBloodRequestService {

    // ==========================================
    // SEARCH RADIUS
    // ==========================================

    /**
     * Initial donor search radius.
     *
     * Hospital → Donors within 10 KM
     */
    private static final double INITIAL_RADIUS_KM = 10.0;

    /**
     * Extended donor search radius.
     *
     * Used when sufficient donors are not
     * available/responding within 10 KM.
     */
    private static final double EXTENDED_RADIUS_KM = 30.0;


    // ==========================================
    // RESPONSE WINDOWS
    // ==========================================

    /**
     * Initial response window for 10 KM donors.
     */
    private static final int INITIAL_RESPONSE_MINUTES = 10;

    /**
     * Response window for newly contacted
     * 30 KM donors.
     */
    private static final int EXTENDED_RESPONSE_MINUTES = 15;


    // ==========================================
    // REPOSITORIES / SERVICES
    // ==========================================

    private final DonorBloodRequestRepository
            donorBloodRequestRepository;

    private final DonorRepository
            donorRepository;

    private final BloodRequestRepository
            bloodRequestRepository;

    private final GeoMatchingEngine
            geoMatchingEngine;

    /**
     * Existing notification service.
     *
     * Used to create the donor in-app notification
     * after a DonorBloodRequest is created.
     */
    private final NotificationService
            notificationService;


    // ==========================================
    // CONSTRUCTOR
    // ==========================================

    public DonorBloodRequestService(
            DonorBloodRequestRepository donorBloodRequestRepository,
            DonorRepository donorRepository,
            BloodRequestRepository bloodRequestRepository,
            GeoMatchingEngine geoMatchingEngine,
            NotificationService notificationService) {

        this.donorBloodRequestRepository =
                donorBloodRequestRepository;

        this.donorRepository =
                donorRepository;

        this.bloodRequestRepository =
                bloodRequestRepository;

        this.geoMatchingEngine =
                geoMatchingEngine;

        this.notificationService =
                notificationService;
    }


    // ==========================================
    // START 10 KM DONOR SEARCH
    // ==========================================
    //
    // Called after a hospital creates a
    // blood request.
    //
    // Flow:
    //
    // Hospital
    //      ↓
    // 10 KM search
    //      ↓
    // Eligible + Available donors
    //      ↓
    // Create donor requests
    //      ↓
    // Create donor notifications
    //
    // ==========================================

    @Transactional
    public List<DonorBloodRequest>
    startDonorSearch(
            BloodRequest bloodRequest) {

        // ==========================================
        // Validate Blood Request
        // ==========================================

        if (bloodRequest == null) {

            throw new IllegalArgumentException(
                    "Blood request cannot be null."
            );
        }


        // ==========================================
        // Validate Request ID
        // ==========================================

        if (bloodRequest.getId() == null) {

            throw new IllegalStateException(
                    "Blood request must be saved before "
                            + "starting donor search."
            );
        }


        // ==========================================
        // Validate Required Units
        // ==========================================

        if (bloodRequest.getUnitsRequired() == null ||
                bloodRequest.getUnitsRequired() <= 0) {

            throw new IllegalStateException(
                    "Units required must be greater than zero."
            );
        }


        // ==========================================
        // Validate Hospital
        // ==========================================

        if (bloodRequest.getHospital() == null) {

            throw new IllegalStateException(
                    "Hospital information is not available."
            );
        }


        // ==========================================
        // Hospital Location
        // ==========================================

        Double hospitalLatitude =
                bloodRequest
                        .getHospital()
                        .getLatitude();

        Double hospitalLongitude =
                bloodRequest
                        .getHospital()
                        .getLongitude();


        if (hospitalLatitude == null ||
                hospitalLongitude == null) {

            throw new IllegalStateException(
                    "Hospital location is not available."
            );
        }


        // ==========================================
        // GET ELIGIBLE + AVAILABLE DONORS
        // ==========================================

        List<Donor> donors =
                donorRepository
                        .findByActiveAndEligibleAndAvailable(
                                true,
                                true,
                                true
                        );


        System.out.println(
                "=========================================="
        );

        System.out.println(
                "DONOR SEARCH STARTED"
        );

        System.out.println(
                "Blood Request ID : "
                        + bloodRequest.getId()
        );

        System.out.println(
                "Blood Group      : "
                        + bloodRequest.getBloodGroup()
        );

        System.out.println(
                "Required Units    : "
                        + bloodRequest.getUnitsRequired()
        );

        System.out.println(
                "Eligible Donors   : "
                        + (donors != null
                        ? donors.size()
                        : 0)
        );

        System.out.println(
                "Search Radius     : "
                        + INITIAL_RADIUS_KM
                        + " KM"
        );

        System.out.println(
                "=========================================="
        );


        // ==========================================
        // FIND DONORS WITHIN 10 KM
        // ==========================================

        List<GeoMatchResult> nearbyDonors =
                geoMatchingEngine.findNearbyDonors(
                        donors,
                        hospitalLatitude,
                        hospitalLongitude,
                        INITIAL_RADIUS_KM
                );


        System.out.println(
                "=========================================="
        );

        System.out.println(
                "GEO MATCH RESULT"
        );

        System.out.println(
                "Blood Request ID : "
                        + bloodRequest.getId()
        );

        System.out.println(
                "Nearby Donors    : "
                        + (nearbyDonors != null
                        ? nearbyDonors.size()
                        : 0)
        );

        System.out.println(
                "=========================================="
        );


        // ==========================================
        // CREATE DONOR REQUESTS
        // ==========================================

        return createDonorRequests(
                bloodRequest,
                nearbyDonors,
                DonorRequestRadius.TEN_KM,
                INITIAL_RESPONSE_MINUTES
        );
    }


    // ==========================================
    // CREATE DONOR REQUESTS
    // ==========================================

    @Transactional
    private List<DonorBloodRequest>
    createDonorRequests(
            BloodRequest bloodRequest,
            List<GeoMatchResult> nearbyDonors,
            DonorRequestRadius radiusLevel,
            int responseMinutes) {

        List<DonorBloodRequest> requests =
                new ArrayList<>();


        // ==========================================
        // No Donors Found
        // ==========================================

        if (nearbyDonors == null ||
                nearbyDonors.isEmpty()) {

            System.out.println(
                    "=========================================="
            );

            System.out.println(
                    "NO NEARBY DONORS FOUND"
            );

            System.out.println(
                    "Blood Request ID : "
                            + bloodRequest.getId()
            );

            System.out.println(
                    "=========================================="
            );

            return requests;
        }


        // ==========================================
        // Process Nearby Donors
        // ==========================================

        for (GeoMatchResult geoResult :
                nearbyDonors) {

            if (geoResult == null ||
                    geoResult.getDonor() == null) {

                continue;
            }


            Donor donor =
                    geoResult.getDonor();


            // ==========================================
            // Validate Donor ID
            // ==========================================

            if (donor.getId() == null) {

                continue;
            }


            // ==========================================
            // Duplicate Prevention
            // ==========================================

            boolean alreadyRequested =
                    donorBloodRequestRepository
                            .existsByBloodRequest_IdAndDonor_Id(
                                    bloodRequest.getId(),
                                    donor.getId()
                            );


            if (alreadyRequested) {

                System.out.println(
                        "Donor request already exists."
                                + " Donor ID: "
                                + donor.getId()
                );

                continue;
            }


            // ==========================================
            // CREATE DONOR BLOOD REQUEST
            // ==========================================

            DonorBloodRequest donorRequest =
                    new DonorBloodRequest();


            donorRequest.setBloodRequest(
                    bloodRequest
            );


            donorRequest.setDonor(
                    donor
            );


            // ==========================================
            // INITIAL STATUS
            // ==========================================

            donorRequest.setStatus(
                    DonorRequestStatus.SENT
            );


            // ==========================================
            // RADIUS LEVEL
            // ==========================================

            donorRequest.setRadiusLevel(
                    radiusLevel
            );


            // ==========================================
            // DISTANCE
            // ==========================================

            donorRequest.setDistanceKm(
                    geoResult.getDistance()
            );


            // ==========================================
            // REQUEST TIME
            // ==========================================

            LocalDateTime now =
                    LocalDateTime.now();


            donorRequest.setSentAt(
                    now
            );


            // ==========================================
            // RESPONSE DEADLINE
            // ==========================================

            donorRequest.setResponseDeadline(
                    now.plusMinutes(
                            responseMinutes
                    )
            );


            // ==========================================
            // SAVE DONOR REQUEST
            // ==========================================

            DonorBloodRequest savedRequest =
                    donorBloodRequestRepository.save(
                            donorRequest
                    );


            requests.add(
                    savedRequest
            );


            // ==========================================
            // DEBUG LOG
            // ==========================================

            System.out.println(
                    "=========================================="
            );

            System.out.println(
                    "DONOR REQUEST CREATED"
            );

            System.out.println(
                    "Donor Request ID : "
                            + savedRequest.getId()
            );

            System.out.println(
                    "Blood Request ID : "
                            + bloodRequest.getId()
            );

            System.out.println(
                    "Donor ID         : "
                            + donor.getId()
            );

            System.out.println(
                    "Donor Email      : "
                            + donor.getEmail()
            );

            System.out.println(
                    "Distance         : "
                            + geoResult.getDistance()
                            + " KM"
            );

            System.out.println(
                    "Radius           : "
                            + radiusLevel
            );

            System.out.println(
                    "Status           : "
                            + savedRequest.getStatus()
            );

            System.out.println(
                    "Response Deadline: "
                            + savedRequest
                            .getResponseDeadline()
            );

            System.out.println(
                    "=========================================="
            );


            // ==========================================
            // CREATE DONOR NOTIFICATION
            // ==========================================
            //
            // IMPORTANT:
            //
            // The DonorBloodRequest is saved FIRST.
            //
            // Then the notification references the
            // existing BloodRequest ID.
            //
            // This prevents notifications from being
            // created for requests that were not saved.
            //
            // ==========================================

            try {

                String patientName =
                        bloodRequest.getPatientName();

                String hospitalName =
                        bloodRequest
                                .getHospital()
                                .getHospitalName();

                notificationService
                        .notifyDonorForBloodRequest(
                                donor.getId(),
                                bloodRequest.getId(),
                                bloodRequest.getBloodGroup().name(),
                                bloodRequest.getUnitsRequired(),
                                patientName,
                                hospitalName,
                                bloodRequest.getRequiredDate()
                        );

                System.out.println(
                        "DONOR NOTIFICATION CREATED"
                );

                System.out.println(
                        "Donor ID         : "
                                + donor.getId()
                );

                System.out.println(
                        "Blood Request ID : "
                                + bloodRequest.getId()
                );


            } catch (Exception e) {

                /*
                 * Notification failure should not
                 * delete the already-created
                 * DonorBloodRequest.
                 *
                 * The donor request remains valid
                 * and can still be retrieved.
                 */

                System.err.println(
                        "FAILED TO CREATE DONOR NOTIFICATION"
                );

                System.err.println(
                        "Donor ID         : "
                                + donor.getId()
                );

                System.err.println(
                        "Blood Request ID : "
                                + bloodRequest.getId()
                );

                System.err.println(
                        "Error            : "
                                + e.getMessage()
                );
            }
        }


        // ==========================================
        // FINAL DEBUG
        // ==========================================

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "DONOR REQUEST CREATION COMPLETED"
        );

        System.out.println(
                "Blood Request ID : "
                        + bloodRequest.getId()
        );

        System.out.println(
                "Requests Created : "
                        + requests.size()
        );

        System.out.println(
                "=========================================="
        );


        return requests;
    }


    // ==========================================
    // ESCALATE TO 30 KM BY REQUEST ID
    // ==========================================

    @Transactional
    public List<DonorBloodRequest>
    escalateToThirtyKilometers(
            Long bloodRequestId) {

        // ==========================================
        // Validate ID
        // ==========================================

        if (bloodRequestId == null) {

            throw new IllegalArgumentException(
                    "Blood request ID cannot be null."
            );
        }


        // ==========================================
        // Find Blood Request
        // ==========================================

        BloodRequest bloodRequest =
                bloodRequestRepository
                        .findById(bloodRequestId)
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "Blood request not found."
                                )
                        );


        // ==========================================
        // Start 30 KM Escalation
        // ==========================================

        return escalateToThirtyKilometers(
                bloodRequest
        );
    }


    // ==========================================
    // ESCALATE TO 30 KM
    // ==========================================

    @Transactional
    public List<DonorBloodRequest>
    escalateToThirtyKilometers(
            BloodRequest bloodRequest) {

        // ==========================================
        // Validate Blood Request
        // ==========================================

        if (bloodRequest == null) {

            throw new IllegalArgumentException(
                    "Blood request cannot be null."
            );
        }


        // ==========================================
        // Validate Request ID
        // ==========================================

        if (bloodRequest.getId() == null) {

            throw new IllegalStateException(
                    "Blood request ID is required."
            );
        }


        // ==========================================
        // Required Units
        // ==========================================

        Integer unitsRequired =
                bloodRequest.getUnitsRequired();


        if (unitsRequired == null ||
                unitsRequired <= 0) {

            throw new IllegalStateException(
                    "Units required must be greater than zero."
            );
        }


        // ==========================================
        // Check Existing Accepted Donors
        // ==========================================

        long acceptedCount =
                donorBloodRequestRepository
                        .countByBloodRequest_IdAndStatus(
                                bloodRequest.getId(),
                                DonorRequestStatus.ACCEPTED
                        );


        // ==========================================
        // Enough Donors Already Accepted
        // ==========================================

        if (acceptedCount >= unitsRequired) {

            return List.of();
        }


        // ==========================================
        // Validate Hospital
        // ==========================================

        if (bloodRequest.getHospital() == null) {

            throw new IllegalStateException(
                    "Hospital information is not available."
            );
        }


        // ==========================================
        // Hospital Location
        // ==========================================

        Double hospitalLatitude =
                bloodRequest
                        .getHospital()
                        .getLatitude();

        Double hospitalLongitude =
                bloodRequest
                        .getHospital()
                        .getLongitude();


        if (hospitalLatitude == null ||
                hospitalLongitude == null) {

            throw new IllegalStateException(
                    "Hospital location is not available."
            );
        }


        // ==========================================
        // Get Eligible + Available Donors
        // ==========================================

        List<Donor> donors =
                donorRepository
                        .findByActiveAndEligibleAndAvailable(
                                true,
                                true,
                                true
                        );


        // ==========================================
        // Find Donors Within 30 KM
        // ==========================================

        List<GeoMatchResult> nearbyDonors =
                geoMatchingEngine.findNearbyDonors(
                        donors,
                        hospitalLatitude,
                        hospitalLongitude,
                        EXTENDED_RADIUS_KM
                );


        // ==========================================
        // Create Requests For NEW Donors
        // ==========================================

        return createDonorRequests(
                bloodRequest,
                nearbyDonors,
                DonorRequestRadius.THIRTY_KM,
                EXTENDED_RESPONSE_MINUTES
        );
    }


    // ==========================================
    // CHECK ENOUGH ACCEPTED DONORS BY REQUEST ID
    // ==========================================

    public boolean hasEnoughAcceptedDonorsByRequestId(
            Long bloodRequestId) {

        if (bloodRequestId == null) {

            return false;
        }


        BloodRequest bloodRequest =
                bloodRequestRepository
                        .findById(bloodRequestId)
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "Blood request not found."
                                )
                        );


        return hasEnoughAcceptedDonors(
                bloodRequest
        );
    }


    // ==========================================
    // CHECK IF ENOUGH DONORS ACCEPTED
    // ==========================================

    public boolean hasEnoughAcceptedDonors(
            BloodRequest bloodRequest) {

        if (bloodRequest == null ||
                bloodRequest.getId() == null) {

            return false;
        }


        Integer unitsRequired =
                bloodRequest.getUnitsRequired();


        if (unitsRequired == null ||
                unitsRequired <= 0) {

            return false;
        }


        long acceptedCount =
                donorBloodRequestRepository
                        .countByBloodRequest_IdAndStatus(
                                bloodRequest.getId(),
                                DonorRequestStatus.ACCEPTED
                        );


        return acceptedCount >= unitsRequired;
    }


    // ==========================================
    // DONOR ACCEPT REQUEST
    // ==========================================

    @Transactional
    public DonorBloodRequest
    acceptRequest(
            Long donorRequestId,
            Long donorId) {

        // ==========================================
        // Find Donor Request
        // ==========================================

        DonorBloodRequest request =
                donorBloodRequestRepository
                        .findById(donorRequestId)
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "Donor blood request not found."
                                )
                        );


        // ==========================================
        // Verify Donor
        // ==========================================

        if (request.getDonor() == null ||
                !request.getDonor()
                        .getId()
                        .equals(donorId)) {

            throw new RuntimeException(
                    "This request does not belong to the donor."
            );
        }


        // ==========================================
        // Check Current Status
        // ==========================================

        if (request.getStatus() !=
                DonorRequestStatus.SENT) {

            throw new IllegalStateException(
                    "This request cannot be accepted."
            );
        }


        // ==========================================
        // Check Response Deadline
        // ==========================================

        if (request.getResponseDeadline() != null &&
                request.getResponseDeadline()
                        .isBefore(LocalDateTime.now())) {

            request.setStatus(
                    DonorRequestStatus.NO_RESPONSE
            );

            donorBloodRequestRepository.save(
                    request
            );

            throw new IllegalStateException(
                    "The response deadline has expired."
            );
        }


        // ==========================================
        // Accept Request
        // ==========================================

        request.setStatus(
                DonorRequestStatus.ACCEPTED
        );


        request.setRespondedAt(
                LocalDateTime.now()
        );


        return donorBloodRequestRepository.save(
                request
        );
    }


    // ==========================================
    // ACCEPT REQUEST BY EMAIL
    // ==========================================
    //
    // JWT email
    //      ↓
    // Donor
    //      ↓
    // Donor ID
    //      ↓
    // Accept request
    //
    // ==========================================

    @Transactional
    public DonorBloodRequest
    acceptRequestByEmail(
            Long donorRequestId,
            String email) {

        // ==========================================
        // Find Logged-in Donor
        // ==========================================

        Donor donor =
                donorRepository
                        .findByEmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "Active donor not found for logged-in user."
                                )
                        );


        // ==========================================
        // Accept Using Donor ID
        // ==========================================

        return acceptRequest(
                donorRequestId,
                donor.getId()
        );
    }


    // ==========================================
    // DONOR REJECT REQUEST
    // ==========================================

    @Transactional
    public DonorBloodRequest
    rejectRequest(
            Long donorRequestId,
            Long donorId) {

        // ==========================================
        // Find Donor Request
        // ==========================================

        DonorBloodRequest request =
                donorBloodRequestRepository
                        .findById(donorRequestId)
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "Donor blood request not found."
                                )
                        );


        // ==========================================
        // Verify Donor
        // ==========================================

        if (request.getDonor() == null ||
                !request.getDonor()
                        .getId()
                        .equals(donorId)) {

            throw new RuntimeException(
                    "This request does not belong to the donor."
            );
        }


        // ==========================================
        // Check Current Status
        // ==========================================

        if (request.getStatus() !=
                DonorRequestStatus.SENT) {

            throw new IllegalStateException(
                    "This request cannot be rejected."
            );
        }


        // ==========================================
        // Check Response Deadline
        // ==========================================

        if (request.getResponseDeadline() != null &&
                request.getResponseDeadline()
                        .isBefore(LocalDateTime.now())) {

            request.setStatus(
                    DonorRequestStatus.NO_RESPONSE
            );

            donorBloodRequestRepository.save(
                    request
            );

            throw new IllegalStateException(
                    "The response deadline has expired."
            );
        }


        // ==========================================
        // Reject Request
        // ==========================================

        request.setStatus(
                DonorRequestStatus.REJECTED
        );


        request.setRespondedAt(
                LocalDateTime.now()
        );


        return donorBloodRequestRepository.save(
                request
        );
    }


    // ==========================================
    // REJECT REQUEST BY EMAIL
    // ==========================================

    @Transactional
    public DonorBloodRequest
    rejectRequestByEmail(
            Long donorRequestId,
            String email) {

        // ==========================================
        // Find Logged-in Donor
        // ==========================================

        Donor donor =
                donorRepository
                        .findByEmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "Active donor not found for logged-in user."
                                )
                        );


        // ==========================================
        // Reject Using Donor ID
        // ==========================================

        return rejectRequest(
                donorRequestId,
                donor.getId()
        );
    }


    // ==========================================
    // GET REQUESTS FOR DONOR
    // ==========================================

    @Transactional(readOnly = true)
    public List<DonorBloodRequest>
    getRequestsForDonor(
            Long donorId) {

        return donorBloodRequestRepository
                .findByDonor_Id(
                        donorId
                );
    }


    // ==========================================
    // GET REQUESTS FOR DONOR BY EMAIL
    // ==========================================
    //
    // JWT email
    //      ↓
    // Find Donor
    //      ↓
    // Donor ID
    //      ↓
    // Get Donor Requests
    //
    // Used by:
    //
    // GET /api/donor-blood-requests/my-requests
    //
    // ==========================================

    @Transactional(readOnly = true)
    public List<DonorBloodRequest>
    getRequestsForDonorByEmail(
            String email) {

        // ==========================================
        // Validate Email
        // ==========================================

        if (email == null ||
                email.isBlank()) {

            throw new IllegalArgumentException(
                    "Donor email cannot be empty."
            );
        }


        // ==========================================
        // Find Active Donor
        // ==========================================

        Donor donor =
                donorRepository
                        .findByEmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "Active donor not found for logged-in user."
                                )
                        );


        // ==========================================
        // Get Donor Requests
        // ==========================================

        return getRequestsForDonor(
                donor.getId()
        );
    }


    // ==========================================
    // GET REQUESTS FOR BLOOD REQUEST
    // ==========================================

    @Transactional(readOnly = true)
    public List<DonorBloodRequest>
    getRequestsForBloodRequest(
            Long bloodRequestId) {

        return donorBloodRequestRepository
                .findByBloodRequest_Id(
                        bloodRequestId
                );
    }


    // ==========================================
    // GET BLOOD REQUEST BY ID
    // ==========================================

    @Transactional(readOnly = true)
    public BloodRequest getBloodRequestById(
            Long bloodRequestId) {

        if (bloodRequestId == null) {

            throw new IllegalArgumentException(
                    "Blood request ID cannot be null."
            );
        }

        return bloodRequestRepository
                .findById(bloodRequestId)
                .orElseThrow(() ->
                        new RuntimeException(
                                "Blood request not found."
                        )
                );
    }


    // ==========================================
    // MARK EXPIRED REQUESTS
    // ==========================================
    //
    // SENT requests whose response deadline
    // has passed become NO_RESPONSE.
    //
    // ==========================================

    @Transactional
    public int markNoResponseRequests() {

        List<DonorBloodRequest> requests =
                donorBloodRequestRepository
                        .findByStatus(
                                DonorRequestStatus.SENT
                        );


        int updatedCount = 0;


        LocalDateTime now =
                LocalDateTime.now();


        // ==========================================
        // Process Requests
        // ==========================================

        for (DonorBloodRequest request :
                requests) {

            if (request.getResponseDeadline() != null &&
                    request.getResponseDeadline()
                            .isBefore(now)) {

                request.setStatus(
                        DonorRequestStatus.NO_RESPONSE
                );


                request.setRespondedAt(
                        now
                );


                donorBloodRequestRepository.save(
                        request
                );


                updatedCount++;
            }
        }


        return updatedCount;
    }
}