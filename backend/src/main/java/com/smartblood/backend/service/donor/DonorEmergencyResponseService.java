package com.smartblood.backend.service.donor;

import com.smartblood.backend.entity.Notification;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.entity.donor.DonorEmergencyResponse;
import com.smartblood.backend.entity.donor.EmergencyResponseStatus;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.exception.BadRequestException;
import com.smartblood.backend.exception.ResourceNotFoundException;

import com.smartblood.backend.repository.bloodbank.BloodRequestRepository;
import com.smartblood.backend.repository.donor.DonorEmergencyResponseRepository;
import com.smartblood.backend.repository.donor.DonorRepository;

import com.smartblood.backend.service.email.EmailService;
import com.smartblood.backend.service.notification.NotificationService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class DonorEmergencyResponseService {

    // ==========================================================
    // DEPENDENCIES
    // ==========================================================

    private final DonorEmergencyResponseRepository
            donorEmergencyResponseRepository;

    private final DonorRepository donorRepository;

    private final BloodRequestRepository bloodRequestRepository;

    private final NotificationService notificationService;

    private final EmailService emailService;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public DonorEmergencyResponseService(

            DonorEmergencyResponseRepository
                    donorEmergencyResponseRepository,

            DonorRepository donorRepository,

            BloodRequestRepository bloodRequestRepository,

            NotificationService notificationService,

            EmailService emailService) {

        this.donorEmergencyResponseRepository =
                donorEmergencyResponseRepository;

        this.donorRepository =
                donorRepository;

        this.bloodRequestRepository =
                bloodRequestRepository;

        this.notificationService =
                notificationService;

        this.emailService =
                emailService;
    }


    // ==========================================================
    // CREATE RESPONSE
    // ==========================================================

    @Transactional
    public DonorEmergencyResponse createResponse(
            DonorEmergencyResponse response) {

        if (response == null) {

            throw new BadRequestException(
                    "Donor Emergency Response cannot be null."
            );
        }


        // ======================================================
        // VALIDATE DONOR
        // ======================================================

        if (response.getDonor() == null ||
                response.getDonor().getId() == null) {

            throw new BadRequestException(
                    "Donor is required."
            );
        }


        // ======================================================
        // VALIDATE BLOOD REQUEST
        // ======================================================

        if (response.getBloodRequest() == null ||
                response.getBloodRequest().getId() == null) {

            throw new BadRequestException(
                    "Blood Request is required."
            );
        }


        Long donorId =
                response.getDonor().getId();

        Long bloodRequestId =
                response.getBloodRequest().getId();


        // ======================================================
        // VALIDATE RESPONSE STATUS
        // ======================================================

        if (response.getResponseStatus() == null) {

            throw new BadRequestException(
                    "Response status is required."
            );
        }


        // ======================================================
        // LOAD DONOR
        // ======================================================

        Donor donor =
                donorRepository
                        .findById(donorId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Donor not found with ID : "
                                                + donorId
                                )
                        );


        // ======================================================
        // LOAD BLOOD REQUEST
        // ======================================================

        BloodRequest bloodRequest =
                bloodRequestRepository
                        .findById(bloodRequestId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Blood Request not found with ID : "
                                                + bloodRequestId
                                )
                        );


        // ======================================================
        // PREVENT DUPLICATE RESPONSE
        // ======================================================

        if (donorEmergencyResponseRepository
                .existsByDonor_IdAndBloodRequest_Id(
                        donorId,
                        bloodRequestId
                )) {

            throw new BadRequestException(
                    "This donor has already responded to this blood request."
            );
        }


        // ======================================================
        // SET ACTUAL RELATIONSHIPS
        // ======================================================

        response.setDonor(donor);

        response.setBloodRequest(bloodRequest);


        // ======================================================
        // RESPONSE TIME
        // ======================================================

        if (response.getRespondedAt() == null) {

            response.setRespondedAt(
                    LocalDateTime.now()
            );
        }


        // ======================================================
        // SAVE RESPONSE
        // ======================================================

        DonorEmergencyResponse savedResponse =
                donorEmergencyResponseRepository.save(
                        response
                );

// ======================================================
// UPDATE BLOOD REQUEST STATUS
// ======================================================
//
// ACCEPTED donor response means a donor has been
// assigned to fulfil the blood request.
//
// REJECTED donor response does NOT change the
// blood request status.
//
// Existing Blood Bank / Hospital APIs are not changed.
// ======================================================

        if (savedResponse.getResponseStatus()
                == EmergencyResponseStatus.ACCEPTED) {

            RequestStatus currentStatus =
                    bloodRequest.getStatus();

            System.out.println(
                    "=========================================="
            );

            System.out.println(
                    "UPDATING BLOOD REQUEST STATUS"
            );

            System.out.println(
                    "Blood Request ID : "
                            + bloodRequest.getId()
            );

            System.out.println(
                    "Current Status   : "
                            + currentStatus
            );

            // --------------------------------------------------
            // ONLY PENDING / APPROVED REQUESTS
            // --------------------------------------------------

            if (currentStatus == RequestStatus.PENDING ||
                    currentStatus == RequestStatus.APPROVED) {

                bloodRequest.setStatus(
                        RequestStatus.DONOR_ASSIGNED
                );

                bloodRequestRepository.save(
                        bloodRequest
                );

                System.out.println(
                        "New Status      : "
                                + bloodRequest.getStatus()
                );

            } else {

                System.out.println(
                        "Blood Request status was NOT changed."
                );

                System.out.println(
                        "Current status does not allow donor assignment."
                );
            }

            System.out.println(
                    "=========================================="
            );
        }
        // ======================================================
        // DEBUG LOG
        // ======================================================

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "DONOR EMERGENCY RESPONSE SAVED"
        );

        System.out.println(
                "Response ID      : "
                        + savedResponse.getId()
        );

        System.out.println(
                "Donor ID         : "
                        + donorId
        );

        System.out.println(
                "Blood Request ID : "
                        + bloodRequestId
        );

        System.out.println(
                "Response Status  : "
                        + savedResponse.getResponseStatus()
        );

        System.out.println(
                "=========================================="
        );


        // ======================================================
        // CREATE HOSPITAL NOTIFICATION
        // ======================================================

        createHospitalNotification(
                savedResponse,
                donor,
                bloodRequest
        );


        return savedResponse;
    }


    // ==========================================================
    // CREATE HOSPITAL NOTIFICATION
    // ==========================================================

    private void createHospitalNotification(

            DonorEmergencyResponse response,

            Donor donor,

            BloodRequest bloodRequest) {

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "HOSPITAL NOTIFICATION FLOW"
        );

        System.out.println(
                "Response ID      : "
                        + response.getId()
        );

        System.out.println(
                "Response Status  : "
                        + response.getResponseStatus()
        );

        System.out.println(
                "Donor ID         : "
                        + donor.getId()
        );

        System.out.println(
                "Blood Request ID : "
                        + bloodRequest.getId()
        );


        // ======================================================
        // VALIDATE HOSPITAL
        // ======================================================

        if (bloodRequest.getHospital() == null) {

            System.out.println(
                    "ERROR: Hospital is NULL."
            );

            System.out.println(
                    "Hospital notification cannot be created."
            );

            System.out.println(
                    "=========================================="
            );

            return;
        }


        Long hospitalId =
                bloodRequest
                        .getHospital()
                        .getId();


        if (hospitalId == null ||
                hospitalId <= 0) {

            System.out.println(
                    "ERROR: Invalid Hospital ID."
            );

            System.out.println(
                    "=========================================="
            );

            return;
        }


        System.out.println(
                "Hospital ID      : "
                        + hospitalId
        );


        // ======================================================
        // DONOR NAME
        // ======================================================

        String donorName =
                donor.getFullName() != null &&
                        !donor.getFullName()
                                .trim()
                                .isEmpty()
                        ? donor.getFullName()
                        : "A donor";


        // ======================================================
        // DONOR PHONE
        // ======================================================

        String donorPhone =
                donor.getPhoneNumber() != null &&
                        !donor.getPhoneNumber()
                                .trim()
                                .isEmpty()
                        ? donor.getPhoneNumber()
                        : "Not available";


        // ======================================================
        // BLOOD GROUP
        // ======================================================

        String bloodGroup =
                bloodRequest.getBloodGroup() != null
                        ? bloodRequest
                        .getBloodGroup()
                        .toString()
                        : "required blood";


        // ======================================================
        // UNITS
        // ======================================================

        Integer units =
                bloodRequest.getUnitsRequired();

        int requiredUnits =
                units != null
                        ? units
                        : 0;


        // ======================================================
        // RESPONSE STATUS
        // ======================================================

        EmergencyResponseStatus responseStatus =
                response.getResponseStatus();


        System.out.println(
                "Response Status  : "
                        + responseStatus
        );


        // ======================================================
        // ACCEPTED
        // ======================================================

        if (responseStatus ==
                EmergencyResponseStatus.ACCEPTED) {

            System.out.println(
                    "DONOR ACCEPTED"
            );


            // --------------------------------------------------
            // IN-APP NOTIFICATION
            // --------------------------------------------------

            System.out.println(
                    "Creating ACCEPTED hospital notification..."
            );


            Notification notification =
                    notificationService
                            .notifyHospitalDonorAccepted(
                                    hospitalId,
                                    bloodRequest.getId(),
                                    bloodGroup,
                                    requiredUnits,
                                    donorName
                            );


            if (notification != null) {

                System.out.println(
                        "ACCEPTED notification created."
                );

                printNotificationDetails(
                        notification
                );

            } else {

                System.out.println(
                        "ERROR: ACCEPTED notification returned NULL."
                );
            }


            // --------------------------------------------------
            // EMAIL
            // --------------------------------------------------

            sendHospitalDonorAcceptedEmail(
                    bloodRequest,
                    donorName,
                    donorPhone,
                    bloodGroup,
                    requiredUnits
            );
        }


        // ======================================================
        // REJECTED
        // ======================================================

        else if (responseStatus ==
                EmergencyResponseStatus.REJECTED) {

            System.out.println(
                    "DONOR REJECTED"
            );


            // --------------------------------------------------
            // IN-APP NOTIFICATION
            // --------------------------------------------------

            System.out.println(
                    "Creating REJECTED hospital notification..."
            );


            Notification notification =
                    notificationService
                            .notifyHospitalDonorDeclined(
                                    hospitalId,
                                    bloodRequest.getId(),
                                    bloodGroup,
                                    requiredUnits,
                                    donorName
                            );


            if (notification != null) {

                System.out.println(
                        "REJECTED notification created successfully."
                );

                printNotificationDetails(
                        notification
                );

            } else {

                System.out.println(
                        "ERROR: REJECTED notification returned NULL."
                );
            }


            // --------------------------------------------------
            // EMAIL
            // --------------------------------------------------

            sendHospitalDonorRejectedEmail(
                    bloodRequest,
                    donorName,
                    donorPhone,
                    bloodGroup,
                    requiredUnits
            );
        }


        // ======================================================
        // UNKNOWN
        // ======================================================

        else {

            System.out.println(
                    "UNKNOWN RESPONSE STATUS : "
                            + responseStatus
            );
        }


        System.out.println(
                "=========================================="
        );
    }


    // ==========================================================
    // PRINT NOTIFICATION DETAILS
    // ==========================================================

    private void printNotificationDetails(
            Notification notification) {

        System.out.println(
                "------------------------------------------"
        );

        System.out.println(
                "Notification ID   : "
                        + notification.getId()
        );

        System.out.println(
                "Title             : "
                        + notification.getTitle()
        );

        System.out.println(
                "Recipient Type    : "
                        + notification.getRecipientType()
        );

        System.out.println(
                "Recipient ID      : "
                        + notification.getRecipientId()
        );

        System.out.println(
                "Notification Type : "
                        + notification.getNotificationType()
        );

        System.out.println(
                "Priority          : "
                        + notification.getPriority()
        );

        System.out.println(
                "Channel           : "
                        + notification.getNotificationChannel()
        );

        System.out.println(
                "Reference Type    : "
                        + notification.getReferenceType()
        );

        System.out.println(
                "Reference ID      : "
                        + notification.getReferenceId()
        );

        System.out.println(
                "Active            : "
                        + notification.getActive()
        );

        System.out.println(
                "Read              : "
                        + notification.getIsRead()
        );

        System.out.println(
                "------------------------------------------"
        );
    }


    // ==========================================================
    // SEND ACCEPTED EMAIL
    // ==========================================================

    private void sendHospitalDonorAcceptedEmail(

            BloodRequest bloodRequest,

            String donorName,

            String donorPhone,

            String bloodGroup,

            int units) {

        if (bloodRequest.getHospital() == null) {

            System.out.println(
                    "ERROR: Hospital is NULL."
            );

            return;
        }


        String hospitalEmail =
                bloodRequest
                        .getHospital()
                        .getEmail();


        if (hospitalEmail == null ||
                hospitalEmail.trim().isEmpty()) {

            System.out.println(
                    "ERROR: Hospital email is not available."
            );

            return;
        }


        String subject =
                "Donor Accepted Emergency Blood Request";


        String message =
                donorName
                        + " has accepted your emergency blood request.\n\n"
                        + "Required Blood Group: "
                        + bloodGroup
                        + "\nRequired Units: "
                        + units
                        + "\nDonor Contact Number: "
                        + donorPhone;


        try {

            emailService.sendEmail(
                    hospitalEmail,
                    subject,
                    message
            );

            System.out.println(
                    "ACCEPTED EMAIL SENT TO : "
                            + hospitalEmail
            );

        } catch (Exception e) {

            System.out.println(
                    "ERROR SENDING ACCEPTED EMAIL : "
                            + e.getMessage()
            );

            e.printStackTrace();
        }
    }


    // ==========================================================
    // SEND REJECTED EMAIL
    // ==========================================================

    private void sendHospitalDonorRejectedEmail(

            BloodRequest bloodRequest,

            String donorName,

            String donorPhone,

            String bloodGroup,

            int units) {

        if (bloodRequest.getHospital() == null) {

            System.out.println(
                    "ERROR: Hospital is NULL."
            );

            return;
        }


        String hospitalEmail =
                bloodRequest
                        .getHospital()
                        .getEmail();


        if (hospitalEmail == null ||
                hospitalEmail.trim().isEmpty()) {

            System.out.println(
                    "ERROR: Hospital email is not available."
            );

            return;
        }


        String subject =
                "Donor Rejected Emergency Blood Request";


        String message =
                donorName
                        + " has rejected your emergency blood request.\n\n"
                        + "Required Blood Group: "
                        + bloodGroup
                        + "\nRequired Units: "
                        + units
                        + "\nDonor Contact Number: "
                        + donorPhone;


        try {

            emailService.sendEmail(
                    hospitalEmail,
                    subject,
                    message
            );

            System.out.println(
                    "REJECTED EMAIL SENT TO : "
                            + hospitalEmail
            );

        } catch (Exception e) {

            System.out.println(
                    "ERROR SENDING REJECTED EMAIL : "
                            + e.getMessage()
            );

            e.printStackTrace();
        }
    }


    // ==========================================================
    // GET RESPONSE BY ID
    // ==========================================================

    @Transactional(readOnly = true)
    public DonorEmergencyResponse getResponseById(
            Long id) {

        validateId(id);

        return donorEmergencyResponseRepository
                .findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Donor Emergency Response not found with ID : "
                                        + id
                        )
                );
    }


    // ==========================================================
    // GET ALL RESPONSES
    // ==========================================================

    @Transactional(readOnly = true)
    public List<DonorEmergencyResponse>
    getAllResponses() {

        return donorEmergencyResponseRepository
                .findAll();
    }


    // ==========================================================
    // GET BY EMERGENCY REQUEST
    // ==========================================================

    @Transactional(readOnly = true)
    public List<DonorEmergencyResponse>
    getResponsesByEmergencyRequest(
            Long emergencyRequestId) {

        validateId(emergencyRequestId);

        if (!bloodRequestRepository
                .existsById(emergencyRequestId)) {

            throw new ResourceNotFoundException(
                    "Blood Request not found with ID : "
                            + emergencyRequestId
            );
        }

        return donorEmergencyResponseRepository
                .findByBloodRequest_Id(
                        emergencyRequestId
                );
    }


    // ==========================================================
    // GET BY DONOR
    // ==========================================================

    @Transactional(readOnly = true)
    public List<DonorEmergencyResponse>
    getResponsesByDonor(
            Long donorId) {

        validateId(donorId);

        if (!donorRepository
                .existsById(donorId)) {

            throw new ResourceNotFoundException(
                    "Donor not found with ID : "
                            + donorId
            );
        }

        return donorEmergencyResponseRepository
                .findByDonor_Id(
                        donorId
                );
    }


    // ==========================================================
    // UPDATE RESPONSE
    // ==========================================================

    @Transactional
    public DonorEmergencyResponse updateResponse(
            Long id,
            DonorEmergencyResponse updatedResponse) {

        validateId(id);

        if (updatedResponse == null) {

            throw new BadRequestException(
                    "Updated Donor Emergency Response cannot be null."
            );
        }


        DonorEmergencyResponse existingResponse =
                donorEmergencyResponseRepository
                        .findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Donor Emergency Response not found with ID : "
                                                + id
                                )
                        );


        // ======================================================
        // OLD STATUS
        // ======================================================

        EmergencyResponseStatus oldStatus =
                existingResponse.getResponseStatus();


        // ======================================================
        // UPDATE STATUS
        // ======================================================

        if (updatedResponse.getResponseStatus() != null) {

            existingResponse.setResponseStatus(
                    updatedResponse.getResponseStatus()
            );
        }


        // ======================================================
        // UPDATE RESPONSE TIME
        // ======================================================

        if (updatedResponse.getRespondedAt() != null) {

            existingResponse.setRespondedAt(
                    updatedResponse.getRespondedAt()
            );
        }


        // ======================================================
        // SAVE
        // ======================================================

        DonorEmergencyResponse savedResponse =
                donorEmergencyResponseRepository.save(
                        existingResponse
                );


        // ======================================================
        // STATUS CHANGED
        // ======================================================

        boolean statusChanged =
                updatedResponse.getResponseStatus() != null
                        && oldStatus != savedResponse.getResponseStatus();

        if (statusChanged) {

            System.out.println(
                    "=========================================="
            );

            System.out.println(
                    "DONOR RESPONSE STATUS CHANGED"
            );

            System.out.println(
                    "Response ID : "
                            + savedResponse.getId()
            );

            System.out.println(
                    "Old Status  : "
                            + oldStatus
            );

            System.out.println(
                    "New Status  : "
                            + savedResponse.getResponseStatus()
            );

            System.out.println(
                    "=========================================="
            );


            // ======================================================
            // UPDATE BLOOD REQUEST STATUS
            // ======================================================
            //
            // If an existing donor response changes to ACCEPTED,
            // the donor is considered assigned.
            //
            // We do NOT check unitsRequired here because we chose
            // the simpler one-donor assignment logic.
            // ======================================================

            if (savedResponse.getResponseStatus()
                    == EmergencyResponseStatus.ACCEPTED) {

                BloodRequest bloodRequest =
                        savedResponse.getBloodRequest();

                RequestStatus currentStatus =
                        bloodRequest.getStatus();

                System.out.println(
                        "Blood Request ID : "
                                + bloodRequest.getId()
                );

                System.out.println(
                        "Current Request Status : "
                                + currentStatus
                );


                if (currentStatus == RequestStatus.PENDING ||
                        currentStatus == RequestStatus.APPROVED) {

                    bloodRequest.setStatus(
                            RequestStatus.DONOR_ASSIGNED
                    );

                    bloodRequestRepository.save(
                            bloodRequest
                    );

                    System.out.println(
                            "Blood Request Status Updated : "
                                    + bloodRequest.getStatus()
                    );

                } else {

                    System.out.println(
                            "Blood Request status was NOT changed."
                    );

                    System.out.println(
                            "Current status does not allow donor assignment."
                    );
                }
            }


            // ======================================================
            // EXISTING HOSPITAL NOTIFICATION FLOW
            // ======================================================

            createHospitalNotification(
                    savedResponse,
                    savedResponse.getDonor(),
                    savedResponse.getBloodRequest()
            );
        }


        return savedResponse;
    }


    // ==========================================================
    // DELETE
    // ==========================================================

    @Transactional
    public void deleteResponse(
            Long id) {

        validateId(id);

        DonorEmergencyResponse response =
                donorEmergencyResponseRepository
                        .findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Donor Emergency Response not found with ID : "
                                                + id
                                )
                        );

        donorEmergencyResponseRepository.delete(
                response
        );
    }


    // ==========================================================
    // VALIDATE ID
    // ==========================================================

    private void validateId(Long id) {

        if (id == null || id <= 0) {

            throw new BadRequestException(
                    "Invalid ID."
            );
        }
    }
}