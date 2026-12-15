package com.smartblood.backend.service.donor;

import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.entity.donor.DonorBloodRequest;
import com.smartblood.backend.enums.donor.DonorRequestRadius;
import com.smartblood.backend.enums.donor.DonorRequestStatus;
import com.smartblood.backend.repository.donor.DonorBloodRequestRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class DonorRequestEscalationService {

    // ==========================================
    // DEPENDENCIES
    // ==========================================

    private final DonorBloodRequestRepository
            donorBloodRequestRepository;

    private final DonorBloodRequestService
            donorBloodRequestService;


    // ==========================================
    // CONSTRUCTOR
    // ==========================================

    public DonorRequestEscalationService(
            DonorBloodRequestRepository donorBloodRequestRepository,
            DonorBloodRequestService donorBloodRequestService) {

        this.donorBloodRequestRepository =
                donorBloodRequestRepository;

        this.donorBloodRequestService =
                donorBloodRequestService;
    }


    // ==========================================
    // PROCESS EXPIRED DONOR REQUESTS
    // ==========================================
    //
    // Workflow:
    //
    // TEN_KM request expires
    //        ↓
    // Mark NO_RESPONSE
    //        ↓
    // Check accepted donors
    //        ↓
    // Enough?
    //   ├── YES → STOP
    //   └── NO
    //        ↓
    // Escalate to 30 KM
    //
    // ==========================================

    @Transactional
    public void processExpiredRequests() {

        LocalDateTime now =
                LocalDateTime.now();


        // ==========================================
        // Find SENT Requests
        // ==========================================

        List<DonorBloodRequest> sentRequests =
                donorBloodRequestRepository
                        .findByStatus(
                                DonorRequestStatus.SENT
                        );


        // ==========================================
        // Process Each Expired Request
        // ==========================================

        for (DonorBloodRequest donorRequest :
                sentRequests) {

            // ------------------------------------------
            // Validate Deadline
            // ------------------------------------------

            if (donorRequest.getResponseDeadline()
                    == null) {

                continue;
            }


            // ------------------------------------------
            // Skip Non-Expired Requests
            // ------------------------------------------

            if (donorRequest
                    .getResponseDeadline()
                    .isAfter(now)) {

                continue;
            }


            // ==========================================
            // Mark As NO_RESPONSE
            // ==========================================

            donorRequest.setStatus(
                    DonorRequestStatus.NO_RESPONSE
            );

            donorRequest.setRespondedAt(
                    now
            );

            donorBloodRequestRepository.save(
                    donorRequest
            );


            // ==========================================
            // Get Blood Request
            // ==========================================

            BloodRequest bloodRequest =
                    donorRequest.getBloodRequest();


            if (bloodRequest == null ||
                    bloodRequest.getId() == null) {

                continue;
            }


            // ==========================================
            // Check Accepted Donors
            // ==========================================

            boolean enoughDonors =
                    donorBloodRequestService
                            .hasEnoughAcceptedDonors(
                                    bloodRequest
                            );


            // ==========================================
            // Enough Donors
            // ==========================================

            if (enoughDonors) {

                continue;
            }


            // ==========================================
            // Check Current Radius
            // ==========================================

            DonorRequestRadius currentRadius =
                    donorRequest.getRadiusLevel();


            // ==========================================
            // Escalate Only TEN_KM
            // ==========================================

            if (currentRadius ==
                    DonorRequestRadius.TEN_KM) {

                escalateToThirtyKilometers(
                        bloodRequest
                );
            }
        }
    }


    // ==========================================
    // ESCALATE TO 30 KM
    // ==========================================
    //
    // This method:
    //
    // 1. Checks whether enough donors already
    //    accepted.
    //
    // 2. Searches within 30 KM.
    //
    // 3. Skips donors already contacted.
    //
    // 4. Creates requests only for new donors.
    //
    // ==========================================

    @Transactional
    public List<DonorBloodRequest>
    escalateToThirtyKilometers(
            Long bloodRequestId) {

        if (bloodRequestId == null) {

            throw new IllegalArgumentException(
                    "Blood request ID cannot be null."
            );
        }


        // ==========================================
        // Find Blood Request
        // ==========================================

        BloodRequest bloodRequest =
                donorBloodRequestService
                        .getBloodRequestById(
                                bloodRequestId
                        );


        return escalateToThirtyKilometers(
                bloodRequest
        );
    }


    // ==========================================
    // ESCALATE BLOOD REQUEST OBJECT
    // ==========================================

    @Transactional
    public List<DonorBloodRequest>
    escalateToThirtyKilometers(
            BloodRequest bloodRequest) {

        if (bloodRequest == null) {

            throw new IllegalArgumentException(
                    "Blood request cannot be null."
            );
        }


        if (bloodRequest.getId() == null) {

            throw new IllegalStateException(
                    "Blood request ID is required."
            );
        }


        // ==========================================
        // Check Accepted Donors
        // ==========================================

        boolean enoughDonors =
                donorBloodRequestService
                        .hasEnoughAcceptedDonors(
                                bloodRequest
                        );


        if (enoughDonors) {

            return List.of();
        }


        // ==========================================
        // Check Whether 30 KM Already Started
        // ==========================================
        //
        // Prevent repeated escalation calls from
        // creating another 30 KM search.
        //
        // ==========================================

        List<DonorBloodRequest> thirtyKmRequests =
                donorBloodRequestRepository
                        .findByBloodRequest_IdAndRadiusLevel(
                                bloodRequest.getId(),
                                DonorRequestRadius.THIRTY_KM
                        );


        if (!thirtyKmRequests.isEmpty()) {

            return List.of();
        }


        // ==========================================
        // Start 30 KM Search
        // ==========================================

        List<DonorBloodRequest> newRequests =
                donorBloodRequestService
                        .escalateToThirtyKilometers(
                                bloodRequest
                        );


        // ==========================================
        // Logging
        // ==========================================

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "DONOR REQUEST ESCALATION"
        );

        System.out.println(
                "Blood Request ID: "
                        + bloodRequest.getId()
        );

        System.out.println(
                "Escalating donor search from 10 KM to 30 KM."
        );

        System.out.println(
                "New 30 KM donor requests created: "
                        + newRequests.size()
        );

        System.out.println(
                "=========================================="
        );


        return newRequests;
    }
}