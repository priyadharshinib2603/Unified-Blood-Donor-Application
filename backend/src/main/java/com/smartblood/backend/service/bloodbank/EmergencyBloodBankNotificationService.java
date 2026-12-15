package com.smartblood.backend.service.bloodbank;

import com.smartblood.backend.entity.Notification;
import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.bloodbank.BloodRequest;

import com.smartblood.backend.enums.RecipientType;
import com.smartblood.backend.enums.common.NotificationChannel;
import com.smartblood.backend.enums.common.NotificationPriority;
import com.smartblood.backend.enums.common.NotificationType;

import com.smartblood.backend.service.email.EmailService;
import com.smartblood.backend.service.notification.NotificationService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;


/**
 * ==========================================================
 * EMERGENCY BLOOD BANK NOTIFICATION SERVICE
 * ==========================================================
 *
 * Purpose:
 *
 * Handles notifications related to the emergency
 * Hospital -> Blood Bank matching flow.
 *
 * This service does NOT replace the existing
 * NotificationService.
 *
 * It only coordinates:
 *
 * 1. Blood Bank in-app notification
 * 2. Hospital in-app notification
 * 3. Hospital email notification
 *
 * Existing Donor ACCEPT / REJECT notification flow
 * remains unchanged.
 *
 * ==========================================================
 */

@Service
public class EmergencyBloodBankNotificationService {


    // ==========================================================
    // DEPENDENCIES
    // ==========================================================

    private final NotificationService notificationService;

    private final EmailService emailService;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public EmergencyBloodBankNotificationService(
            NotificationService notificationService,
            EmailService emailService) {

        this.notificationService =
                notificationService;

        this.emailService =
                emailService;
    }


    // ==========================================================
    // NOTIFY BLOOD BANK OF EMERGENCY REQUEST
    // ==========================================================
    //
    // This is called when:
    //
    // Hospital creates an emergency request
    // AND
    // Blood Bank inventory does NOT already fulfil it.
    //
    // The selected / suitable Blood Bank receives:
    //
    // IN-APP notification
    // EMAIL notification
    //
    // ==========================================================

    @Transactional
    public void notifyBloodBankOfEmergencyRequest(
            BloodRequest bloodRequest,
            BloodBank bloodBank) {

        if (bloodRequest == null ||
                bloodBank == null) {

            return;
        }


        if (bloodRequest.getId() == null ||
                bloodBank.getId() == null) {

            return;
        }


        if (bloodRequest.getHospital() == null) {

            return;
        }


        String bloodGroup =
                bloodRequest
                        .getBloodGroup() != null
                        ? bloodRequest
                        .getBloodGroup()
                        .name()
                        : "Required blood";


        int units =
                bloodRequest.getUnitsRequired() != null
                        ? bloodRequest
                        .getUnitsRequired()
                        : 0;


        String hospitalName =
                bloodRequest
                        .getHospital()
                        .getHospitalName() != null
                        ? bloodRequest
                        .getHospital()
                        .getHospitalName()
                        : "Hospital";


        String bloodBankName =
                bloodBank.getBloodBankName() != null
                        ? bloodBank.getBloodBankName()
                        : "Blood Bank";


        // ======================================================
        // IN-APP NOTIFICATION
        // ======================================================

        String title =
                "Emergency Blood Request";


        String message =
                "Emergency blood request from "
                        + hospitalName
                        + " for "
                        + units
                        + " unit(s) of "
                        + bloodGroup
                        + " blood.";


        notificationService.createNotification(

                title,

                message,

                NotificationType.EMERGENCY_REQUEST,

                NotificationPriority.EMERGENCY,

                NotificationChannel.IN_APP,

                RecipientType.BLOOD_BANK,

                bloodBank.getId(),

                "BLOOD_REQUEST",

                bloodRequest.getId()
        );


        // ======================================================
        // BLOOD BANK EMAIL
        // ======================================================

        String bloodBankEmail =
                getBloodBankEmail(
                        bloodBank
                );


        if (bloodBankEmail != null &&
                !bloodBankEmail.isBlank()) {

            String emailSubject =
                    "Emergency Blood Request - "
                            + bloodGroup;


            String emailMessage =
                    "Emergency Blood Request\n\n"

                            + "Hospital: "
                            + hospitalName
                            + "\n"

                            + "Blood Group: "
                            + bloodGroup
                            + "\n"

                            + "Units Required: "
                            + units
                            + "\n"

                            + "Request ID: "
                            + bloodRequest.getId()
                            + "\n\n"

                            + "Please login to the Smart Blood "
                            + "Donor App to review this request.";


            emailService.sendEmail(
                    bloodBankEmail,
                    emailSubject,
                    emailMessage
            );
        }
    }


    // ==========================================================
    // NOTIFY HOSPITAL - BLOOD AVAILABLE
    // ==========================================================
    //
    // Called when a suitable Blood Bank is found.
    //
    // IMPORTANT:
    //
    // This does NOT reserve inventory.
    //
    // It only informs the Hospital that blood
    // is available at the selected Blood Bank.
    //
    // ==========================================================

    @Transactional
    public void notifyHospitalBloodAvailable(
            BloodRequest bloodRequest,
            BloodBank bloodBank,
            Integer availableUnits,
            double distanceKm) {

        if (bloodRequest == null ||
                bloodBank == null ||
                bloodRequest.getHospital() == null) {

            return;
        }


        if (bloodRequest.getId() == null ||
                bloodBank.getId() == null) {

            return;
        }


        Long hospitalId =
                bloodRequest
                        .getHospital()
                        .getId();


        if (hospitalId == null) {

            return;
        }


        String bloodGroup =
                bloodRequest
                        .getBloodGroup() != null
                        ? bloodRequest
                        .getBloodGroup()
                        .name()
                        : "Required blood";


        int requiredUnits =
                bloodRequest.getUnitsRequired() != null
                        ? bloodRequest.getUnitsRequired()
                        : 0;


        String bloodBankName =
                bloodBank.getBloodBankName() != null
                        ? bloodBank.getBloodBankName()
                        : "Blood Bank";


        String address =
                buildAddress(
                        bloodBank
                );


        String phone =
                bloodBank.getPhoneNumber() != null
                        ? bloodBank.getPhoneNumber()
                        : "Not available";


        // ======================================================
        // IN-APP MESSAGE
        // ======================================================

        String message =
                "Blood is available at "
                        + bloodBankName
                        + ".\n"
                        + "Blood Group: "
                        + bloodGroup
                        + "\n"
                        + "Units Required: "
                        + requiredUnits
                        + "\n"
                        + "Available Units: "
                        + (availableUnits != null
                        ? availableUnits
                        : 0)
                        + "\n"
                        + "Distance: "
                        + String.format(
                        "%.2f",
                        distanceKm
                )
                        + " km"
                        + "\n"
                        + "Address: "
                        + address
                        + "\n"
                        + "Phone: "
                        + phone;


        notificationService.createNotification(

                "Blood Available",

                message,

                NotificationType.REQUEST_ACCEPTED,

                NotificationPriority.EMERGENCY,

                NotificationChannel.IN_APP,

                RecipientType.HOSPITAL,

                hospitalId,

                "BLOOD_REQUEST",

                bloodRequest.getId()
        );


        // ======================================================
        // HOSPITAL EMAIL
        // ======================================================

        String hospitalEmail =
                getHospitalEmail(
                        bloodRequest
                );


        if (hospitalEmail != null &&
                !hospitalEmail.isBlank()) {

            String emailSubject =
                    "Blood Available - "
                            + bloodGroup
                            + " - Request #"
                            + bloodRequest.getId();


            String emailMessage =
                    "Blood Available\n\n"

                            + "Your emergency blood request "
                            + "can be fulfilled from the following "
                            + "Blood Bank.\n\n"

                            + "Request ID: "
                            + bloodRequest.getId()
                            + "\n"

                            + "Blood Group: "
                            + bloodGroup
                            + "\n"

                            + "Units Required: "
                            + requiredUnits
                            + "\n"

                            + "Available Units: "
                            + (availableUnits != null
                            ? availableUnits
                            : 0)
                            + "\n\n"

                            + "Blood Bank Details\n"
                            + "-------------------------\n"

                            + "Name: "
                            + bloodBankName
                            + "\n"

                            + "Address: "
                            + address
                            + "\n"

                            + "Phone: "
                            + phone
                            + "\n"

                            + "Distance: "
                            + String.format(
                            "%.2f",
                            distanceKm
                    )
                            + " km\n\n"

                            + "Please review the request "
                            + "in the Smart Blood Donor App.";


            emailService.sendEmail(
                    hospitalEmail,
                    emailSubject,
                    emailMessage
            );
        }
    }


    // ==========================================================
    // GET BLOOD BANK EMAIL
    // ==========================================================

    private String getBloodBankEmail(
            BloodBank bloodBank) {

        if (bloodBank == null) {

            return null;
        }


        // Prefer Blood Bank profile email

        if (bloodBank.getEmail() != null &&
                !bloodBank.getEmail().isBlank()) {

            return bloodBank.getEmail();
        }


        // Fallback to linked User email

        if (bloodBank.getUser() != null &&
                bloodBank.getUser().getEmail() != null &&
                !bloodBank.getUser().getEmail().isBlank()) {

            return bloodBank
                    .getUser()
                    .getEmail();
        }


        return null;
    }


    // ==========================================================
    // GET HOSPITAL EMAIL
    // ==========================================================

    private String getHospitalEmail(
            BloodRequest bloodRequest) {

        if (bloodRequest == null ||
                bloodRequest.getHospital() == null) {

            return null;
        }


        if (bloodRequest
                .getHospital()
                .getEmail() != null &&
                !bloodRequest
                        .getHospital()
                        .getEmail()
                        .isBlank()) {

            return bloodRequest
                    .getHospital()
                    .getEmail();
        }


        if (bloodRequest
                .getHospital()
                .getUser() != null &&
                bloodRequest
                        .getHospital()
                        .getUser()
                        .getEmail() != null &&
                !bloodRequest
                        .getHospital()
                        .getUser()
                        .getEmail()
                        .isBlank()) {

            return bloodRequest
                    .getHospital()
                    .getUser()
                    .getEmail();
        }


        return null;
    }


    // ==========================================================
    // BUILD BLOOD BANK ADDRESS
    // ==========================================================

    private String buildAddress(
            BloodBank bloodBank) {

        if (bloodBank == null) {

            return "Not available";
        }


        StringBuilder address =
                new StringBuilder();


        if (bloodBank.getAddress() != null &&
                !bloodBank.getAddress().isBlank()) {

            address.append(
                    bloodBank.getAddress()
            );
        }


        if (bloodBank.getCity() != null &&
                !bloodBank.getCity().isBlank()) {

            appendSeparator(address);

            address.append(
                    bloodBank.getCity()
            );
        }


        if (bloodBank.getDistrict() != null &&
                !bloodBank.getDistrict().isBlank()) {

            appendSeparator(address);

            address.append(
                    bloodBank.getDistrict()
            );
        }


        if (bloodBank.getState() != null &&
                !bloodBank.getState().isBlank()) {

            appendSeparator(address);

            address.append(
                    bloodBank.getState()
            );
        }


        if (bloodBank.getPincode() != null &&
                !bloodBank.getPincode().isBlank()) {

            appendSeparator(address);

            address.append(
                    bloodBank.getPincode()
            );
        }


        if (address.length() == 0) {

            return "Not available";
        }


        return address.toString();
    }


    // ==========================================================
    // ADDRESS SEPARATOR
    // ==========================================================

    private void appendSeparator(
            StringBuilder address) {

        if (address.length() > 0) {

            address.append(", ");
        }
    }
}