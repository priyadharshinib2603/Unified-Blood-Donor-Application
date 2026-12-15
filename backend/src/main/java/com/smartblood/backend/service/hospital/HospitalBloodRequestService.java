package com.smartblood.backend.service.hospital;

import com.smartblood.backend.ai.decision.DecisionResult;
import com.smartblood.backend.service.notification.NotificationService;
import com.smartblood.backend.dto.hospital.request.CreateBloodRequest;
import com.smartblood.backend.dto.hospital.response.AIRecommendationResponse;
import com.smartblood.backend.dto.hospital.response.HospitalBloodRequestResponse;

import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.entity.hospital.Hospital;

import com.smartblood.backend.enums.common.RequestStatus;

import com.smartblood.backend.exception.BadRequestException;
import com.smartblood.backend.exception.ResourceNotFoundException;

import com.smartblood.backend.repository.bloodbank.BloodRequestRepository;
import com.smartblood.backend.repository.hospital.HospitalRepository;

import com.smartblood.backend.service.ai.AIRecommendationService;
import com.smartblood.backend.service.bloodbank.EmergencyBloodBankMatchingService;
import com.smartblood.backend.service.donor.DonorBloodRequestService;

import lombok.RequiredArgsConstructor;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;


@Service
@RequiredArgsConstructor
public class HospitalBloodRequestService {

    // ==========================================================
    // REPOSITORIES
    // ==========================================================

    private final BloodRequestRepository
            bloodRequestRepository;

    private final HospitalRepository
            hospitalRepository;
// ==========================================================
// NOTIFICATION SERVICE
// ==========================================================

    private final NotificationService notificationService;

    // ==========================================================
    // BLOOD BANK MATCHING SERVICE
    // ==========================================================

    private final EmergencyBloodBankMatchingService
            emergencyBloodBankMatchingService;


    // ==========================================================
    // AI SERVICE
    // ==========================================================

    private final AIRecommendationService
            aiRecommendationService;


    // ==========================================================
    // DONOR REQUEST SERVICE
    // ==========================================================

    private final DonorBloodRequestService
            donorBloodRequestService;


    // ==========================================================
    // CREATE BLOOD REQUEST
    // ==========================================================

    @Transactional
    public BloodRequest createBloodRequest(
            String email,
            CreateBloodRequest request) {

        // ======================================================
        // VALIDATE REQUEST
        // ======================================================

        if (request == null) {

            throw new BadRequestException(
                    "Blood request data cannot be null."
            );
        }


        // ======================================================
        // FIND LOGGED-IN HOSPITAL
        // ======================================================

        Hospital hospital =
                hospitalRepository
                        .findByUser_EmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Active hospital not found for logged-in user."
                                )
                        );


        // ======================================================
        // VALIDATE HOSPITAL STATUS
        // ======================================================

        if (hospital.getHospitalStatus() == null) {

            throw new BadRequestException(
                    "Hospital status is not available."
            );
        }


        String hospitalStatus =
                hospital.getHospitalStatus()
                        .name();


        if ("INACTIVE".equals(hospitalStatus)) {

            throw new BadRequestException(
                    "Inactive hospital cannot create blood requests."
            );
        }


        if ("TEMPORARILY_CLOSED".equals(hospitalStatus)) {

            throw new BadRequestException(
                    "Temporarily closed hospital cannot create blood requests."
            );
        }


        if ("UNDER_MAINTENANCE".equals(hospitalStatus)) {

            throw new BadRequestException(
                    "Hospital under maintenance cannot create blood requests."
            );
        }


        // ======================================================
        // CREATE BLOOD REQUEST
        // ======================================================

        BloodRequest bloodRequest =
                new BloodRequest();


        // ======================================================
        // LINK HOSPITAL
        // ======================================================

        bloodRequest.setHospital(
                hospital
        );


        // ======================================================
        // PATIENT INFORMATION
        // ======================================================

        bloodRequest.setPatientName(
                request.getPatientName()
        );

        bloodRequest.setPatientAge(
                request.getPatientAge()
        );

        bloodRequest.setPatientContactMobile(
                request.getPatientContactMobile()
        );


        // ======================================================
        // BLOOD REQUIREMENT
        // ======================================================

        bloodRequest.setBloodGroup(
                request.getBloodGroup()
        );

        bloodRequest.setUnitsRequired(
                request.getUnitsRequired()
        );

        bloodRequest.setReason(
                request.getReason()
        );

        bloodRequest.setRequiredDate(
                request.getRequiredDate()
        );


        // ======================================================
        // URGENCY INFORMATION
        // ======================================================

        bloodRequest.setPatientCondition(
                request.getPatientCondition()
        );

        bloodRequest.setUrgencyLevel(
                request.getUrgencyLevel()
        );

        bloodRequest.setRequiredBefore(
                request.getRequiredBefore()
        );


        // ======================================================
        // CONTACT INFORMATION
        // ======================================================

        bloodRequest.setContactPersonName(
                request.getContactPersonName()
        );

        bloodRequest.setContactPersonMobile(
                request.getContactPersonMobile()
        );


        // ======================================================
        // BACKEND CONTROLLED FIELDS
        // ======================================================

        bloodRequest.setStatus(
                RequestStatus.PENDING
        );

        bloodRequest.setActive(
                true
        );

        bloodRequest.setReservedUnits(
                0
        );

        bloodRequest.setAiProcessed(
                false
        );

        bloodRequest.setAiPriorityScore(
                0.0
        );

        bloodRequest.setRecommendedDonors(
                0
        );

        /*
         * Initial donor search radius.
         *
         * This is retained from the existing implementation.
         */
        bloodRequest.setSearchRadiusKm(
                10.0
        );


        // ======================================================
        // SAVE INITIAL REQUEST
        // ======================================================

        BloodRequest savedRequest =
                bloodRequestRepository.save(
                        bloodRequest
                );


        // ======================================================
        // RUN AI
        // ======================================================

        processAIRecommendation(
                savedRequest
        );


        // ======================================================
        // UPDATE HOSPITAL REQUEST COUNT
        // ======================================================

        Integer currentRequestCount =
                hospital.getTotalBloodRequests();

        if (currentRequestCount == null) {

            currentRequestCount = 0;
        }

        hospital.setTotalBloodRequests(
                currentRequestCount + 1
        );

        hospitalRepository.save(
                hospital
        );


        // ======================================================
        // SAVE AI RESULT
        // ======================================================

        savedRequest =
                bloodRequestRepository.save(
                        savedRequest
                );


        // ======================================================
        // ======================================================
        // BLOOD BANK FIRST FLOW
        // ======================================================
        //
        // IMPORTANT:
        //
        // We check Blood Bank inventory BEFORE donor search.
        //
        // The existing donor API is NOT removed.
        //
        // It is called only when no suitable Blood Bank
        // is available.
        //
        // ======================================================

        Optional<BloodBank> availableBloodBank =
                emergencyBloodBankMatchingService
                        .findNearestAvailableBloodBank(
                                savedRequest
                        );


        // ======================================================
        // BLOOD BANK AVAILABLE
        // ======================================================

        if (availableBloodBank.isPresent()) {

            BloodBank bloodBank =
                    availableBloodBank.get();


            System.out.println(
                    "=========================================="
            );

            System.out.println(
                    "BLOOD BANK INVENTORY AVAILABLE"
            );

            System.out.println(
                    "Blood Request ID : "
                            + savedRequest.getId()
            );

            System.out.println(
                    "Blood Group : "
                            + savedRequest.getBloodGroup()
            );

            System.out.println(
                    "Required Units : "
                            + savedRequest.getUnitsRequired()
            );

            System.out.println(
                    "Blood Bank ID : "
                            + bloodBank.getId()
            );

            System.out.println(
                    "Blood Bank Name : "
                            + bloodBank.getBloodBankName()
            );

            System.out.println(
                    "Distance from Hospital : "
                            + emergencyBloodBankMatchingService
                            .getDistanceFromHospital(
                                    savedRequest,
                                    bloodBank
                            )
                            + " KM"
            );

            System.out.println(
                    "=========================================="
            );


            /*
             * ==================================================
             * IMPORTANT
             * ==================================================
             *
             * Blood Bank has sufficient inventory.
             *
             * DO NOT start donor search.
             *
             * The existing donor notification flow is therefore
             * not triggered when blood is already available.
             *
             * Inventory is NOT reserved here.
             *
             * Reservation / fulfillment will be handled by the
             * Blood Bank acceptance/fulfillment flow later.
             *
             * ==================================================
             */
            // ======================================================
// SEND REQUEST TO MATCHED BLOOD BANK
// ======================================================

            // ======================================================
// SEND IN-APP NOTIFICATION TO BLOOD BANK
// ======================================================

            notificationService.notifyBloodBankForBloodRequest(

                    bloodBank.getId(),

                    savedRequest.getId(),

                    savedRequest.getBloodGroup().name(),

                    savedRequest.getUnitsRequired(),

                    hospital.getHospitalName()
            );


// ======================================================
// SEND EMAIL TO BLOOD BANK
// ======================================================

            notificationService.sendBloodRequestToBloodBankEmail(

                    bloodBank.getEmail(),

                    bloodBank.getBloodBankName(),

                    savedRequest.getId(),

                    savedRequest.getBloodGroup().name(),

                    savedRequest.getUnitsRequired(),

                    hospital.getHospitalName(),

                    hospital.getEmail(),

                    hospital.getPhoneNumber()
            );
        }


        // ======================================================
        // NO BLOOD BANK AVAILABLE
        // ======================================================

        else {

            System.out.println(
                    "=========================================="
            );

            System.out.println(
                    "NO SUITABLE BLOOD BANK FOUND"
            );

            System.out.println(
                    "Blood Request ID : "
                            + savedRequest.getId()
            );

            System.out.println(
                    "Blood Group : "
                            + savedRequest.getBloodGroup()
            );

            System.out.println(
                    "Required Units : "
                            + savedRequest.getUnitsRequired()
            );

            System.out.println(
                    "Starting existing donor search..."
            );

            System.out.println(
                    "=========================================="
            );


            // ==================================================
            // EXISTING DONOR FLOW
            // ==================================================
            //
            // DO NOT MODIFY THIS API.
            //
            // Your existing donor notification + email flow
            // continues from here.
            //
            // ==================================================

            donorBloodRequestService
                    .startDonorSearch(
                            savedRequest
                    );
        }


        // ======================================================
        // RETURN
        // ======================================================

        return savedRequest;
    }


    // ==========================================================
    // GET MY BLOOD REQUESTS
    // ==========================================================

    @Transactional(readOnly = true)
    public List<HospitalBloodRequestResponse>
    getMyBloodRequests(
            String email) {

        // ======================================================
        // FIND LOGGED-IN HOSPITAL
        // ======================================================

        Hospital hospital =
                hospitalRepository
                        .findByUser_EmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Active hospital not found for logged-in user."
                                )
                        );


        // ======================================================
        // FIND ACTIVE REQUESTS
        // ======================================================

        List<BloodRequest> requests =
                bloodRequestRepository
                        .findByHospital_IdAndActive(
                                hospital.getId(),
                                true
                        );


        // ======================================================
        // ENTITY → DTO
        // ======================================================

        return requests.stream()

                .map(
                        HospitalBloodRequestResponse::new
                )

                .collect(
                        Collectors.toList()
                );
    }


    // ==========================================================
    // GET SINGLE BLOOD REQUEST
    // ==========================================================

    @Transactional(readOnly = true)
    public HospitalBloodRequestResponse
    getMyBloodRequest(
            String email,
            Long requestId) {

        // ======================================================
        // FIND LOGGED-IN HOSPITAL
        // ======================================================

        Hospital hospital =
                hospitalRepository
                        .findByUser_EmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Active hospital not found for logged-in user."
                                )
                        );


        // ======================================================
        // FIND REQUEST
        // ======================================================

        BloodRequest bloodRequest =
                bloodRequestRepository
                        .findByIdAndHospital_IdAndActive(
                                requestId,
                                hospital.getId(),
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Blood request not found for this hospital."
                                )
                        );


        // ======================================================
        // RETURN
        // ======================================================

        return new HospitalBloodRequestResponse(
                bloodRequest
        );
    }


    // ==========================================================
    // GET AI RECOMMENDATIONS
    // ==========================================================

    @Transactional(readOnly = true)
    public AIRecommendationResponse
    getAIRecommendations(
            String email,
            Long requestId) {

        // ======================================================
        // VALIDATE REQUEST ID
        // ======================================================

        if (requestId == null || requestId <= 0) {

            throw new BadRequestException(
                    "Invalid blood request ID."
            );
        }


        // ======================================================
        // FIND LOGGED-IN HOSPITAL
        // ======================================================

        Hospital hospital =
                hospitalRepository
                        .findByUser_EmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Active hospital not found for logged-in user."
                                )
                        );


        // ======================================================
        // FIND REQUEST
        // ======================================================

        BloodRequest bloodRequest =
                bloodRequestRepository
                        .findByIdAndHospital_IdAndActive(
                                requestId,
                                hospital.getId(),
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Blood request not found for this hospital."
                                )
                        );


        // ======================================================
        // RUN AI
        // ======================================================

        DecisionResult decision =
                aiRecommendationService
                        .recommendDonors(
                                bloodRequest
                        );


        // ======================================================
        // UPDATE AI INFORMATION
        // ======================================================

        if (decision != null) {

            if (decision.getPriority() != null) {

                bloodRequest.setAiPriorityScore(
                        decision
                                .getPriority()
                                .getPriorityScore()
                );
            }


            if (decision.getFinalDecision() != null) {

                bloodRequest.setAiDecision(
                        decision.getFinalDecision()
                );
            }


            if (decision.getRecommendedDonors() != null) {

                bloodRequest.setRecommendedDonors(
                        decision
                                .getRecommendedDonors()
                                .size()
                );
            }


            bloodRequest.setAiProcessed(
                    true
            );


            // ==================================================
            // SAVE UPDATED AI DATA
            // ==================================================

            bloodRequestRepository.save(
                    bloodRequest
            );
        }


        // ======================================================
        // RETURN AI RESPONSE
        // ======================================================

        return new AIRecommendationResponse(
                decision
        );
    }


    // ==========================================================
    // AI PROCESSING
    // ==========================================================

    private void processAIRecommendation(
            BloodRequest request) {

        DecisionResult decision =
                aiRecommendationService
                        .recommendDonors(
                                request
                        );


        // ======================================================
        // AI FAILED
        // ======================================================

        if (decision == null) {

            request.setAiProcessed(
                    false
            );

            return;
        }


        // ======================================================
        // AI PRIORITY
        // ======================================================

        if (decision.getPriority() != null) {

            request.setAiPriorityScore(
                    decision
                            .getPriority()
                            .getPriorityScore()
            );
        }


        // ======================================================
        // AI DECISION
        // ======================================================

        if (decision.getFinalDecision() != null) {

            request.setAiDecision(
                    decision.getFinalDecision()
            );
        }


        // ======================================================
        // RECOMMENDED DONORS
        // ======================================================

        if (decision.getRecommendedDonors() != null) {

            request.setRecommendedDonors(
                    decision
                            .getRecommendedDonors()
                            .size()
            );
        }


        // ======================================================
        // AI COMPLETE
        // ======================================================

        request.setAiProcessed(
                true
        );
    }
}