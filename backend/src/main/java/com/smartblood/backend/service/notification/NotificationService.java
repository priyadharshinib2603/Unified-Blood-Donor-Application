package com.smartblood.backend.service.notification;

import com.smartblood.backend.entity.Notification;
import com.smartblood.backend.enums.RecipientType;
import com.smartblood.backend.enums.common.NotificationChannel;
import com.smartblood.backend.enums.common.NotificationPriority;
import com.smartblood.backend.enums.common.NotificationType;
import com.smartblood.backend.exception.BadRequestException;
import com.smartblood.backend.exception.ResourceNotFoundException;
import com.smartblood.backend.repository.NotificationRepository;
import com.smartblood.backend.service.email.EmailService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.time.LocalDate;
@Service
public class NotificationService {

    // ==========================================================
    // DEPENDENCIES
    // ==========================================================

    private final NotificationRepository notificationRepository;

    private final EmailService emailService;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public NotificationService(
            NotificationRepository notificationRepository,
            EmailService emailService) {

        this.notificationRepository =
                notificationRepository;

        this.emailService =
                emailService;
    }


    // ==========================================================
    // CREATE NOTIFICATION
    // ==========================================================

    @Transactional
    public Notification createNotification(
            Notification notification) {

        validateNotification(notification);

        // ------------------------------------------------------
        // DEFAULT PRIORITY
        // ------------------------------------------------------

        if (notification.getPriority() == null) {

            notification.setPriority(
                    NotificationPriority.MEDIUM
            );
        }

        // ------------------------------------------------------
        // DEFAULT CHANNEL
        // ------------------------------------------------------

        if (notification.getNotificationChannel() == null) {

            notification.setNotificationChannel(
                    NotificationChannel.IN_APP
            );
        }

        // ------------------------------------------------------
        // DEFAULT READ STATUS
        // ------------------------------------------------------

        if (notification.getIsRead() == null) {

            notification.setIsRead(false);
        }

        // ------------------------------------------------------
        // DEFAULT ACTIVE STATUS
        // ------------------------------------------------------

        if (notification.getActive() == null) {

            notification.setActive(true);
        }

        // ------------------------------------------------------
        // RESET READ TIMESTAMP
        // ------------------------------------------------------

        if (Boolean.FALSE.equals(
                notification.getIsRead())) {

            notification.setReadAt(null);
        }

        // ------------------------------------------------------
        // SAVE NOTIFICATION
        // ------------------------------------------------------

        Notification savedNotification =
                notificationRepository.save(notification);

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "NOTIFICATION CREATED"
        );

        System.out.println(
                "Notification ID : "
                        + savedNotification.getId()
        );

        System.out.println(
                "Title : "
                        + savedNotification.getTitle()
        );

        System.out.println(
                "Type : "
                        + savedNotification.getNotificationType()
        );

        System.out.println(
                "Channel : "
                        + savedNotification.getNotificationChannel()
        );

        System.out.println(
                "Recipient Type : "
                        + savedNotification.getRecipientType()
        );

        System.out.println(
                "Recipient ID : "
                        + savedNotification.getRecipientId()
        );

        System.out.println(
                "Reference Type : "
                        + savedNotification.getReferenceType()
        );

        System.out.println(
                "Reference ID : "
                        + savedNotification.getReferenceId()
        );

        System.out.println(
                "=========================================="
        );

        return savedNotification;
    }


    // ==========================================================
    // CREATE SIMPLE NOTIFICATION
    // ==========================================================

    @Transactional
    public Notification createNotification(
            String title,
            String message,
            NotificationType notificationType,
            NotificationPriority priority,
            NotificationChannel channel,
            RecipientType recipientType,
            Long recipientId,
            String referenceType,
            Long referenceId) {

        Notification notification =
                new Notification();

        notification.setTitle(title);

        notification.setMessage(message);

        notification.setNotificationType(
                notificationType
        );

        notification.setPriority(
                priority != null
                        ? priority
                        : NotificationPriority.MEDIUM
        );

        notification.setNotificationChannel(
                channel != null
                        ? channel
                        : NotificationChannel.IN_APP
        );

        notification.setRecipientType(
                recipientType
        );

        notification.setRecipientId(
                recipientId
        );

        notification.setReferenceType(
                referenceType
        );

        notification.setReferenceId(
                referenceId
        );

        notification.setIsRead(false);

        notification.setActive(true);

        return createNotification(notification);
    }


    // ==========================================================
    // BLOOD REQUEST ACCEPTED
    // ==========================================================
    //
    // Blood Bank accepts Hospital blood request.
    //
    // PENDING → APPROVED
    //
    // Recipient:
    // HOSPITAL
    //
    // Reference:
    // BLOOD_REQUEST
    //
    // ==========================================================

    @Transactional
    public Notification notifyHospitalRequestAccepted(
            Long hospitalId,
            Long requestId,
            String bloodGroup,
            int units,
            String bloodBankName) {

        validateRecipientId(
                hospitalId,
                "Hospital ID"
        );

        validateReferenceId(
                requestId,
                "Blood Request ID"
        );

        validateBloodGroup(
                bloodGroup
        );

        validateUnits(
                units
        );

        if (bloodBankName == null ||
                bloodBankName.trim().isEmpty()) {

            bloodBankName =
                    "Blood Bank";
        }

        String title =
                "Blood Request Approved";

        String message =
                "Your request for "
                        + units
                        + " unit(s) of "
                        + bloodGroup
                        + " blood has been accepted by "
                        + bloodBankName
                        + ".";

        return createNotification(
                title,
                message,
                NotificationType.REQUEST_ACCEPTED,
                NotificationPriority.HIGH,
                NotificationChannel.IN_APP,
                RecipientType.HOSPITAL,
                hospitalId,
                "BLOOD_REQUEST",
                requestId
        );
    }


    // ==========================================================
    // BLOOD REQUEST REJECTED
    // ==========================================================
    //
    // Blood Bank rejects Hospital blood request.
    //
    // PENDING → REJECTED
    //
    // Inventory:
    // NO CHANGE
    //
    // Recipient:
    // HOSPITAL
    //
    // ==========================================================

    @Transactional
    public Notification notifyHospitalRequestRejected(
            Long hospitalId,
            Long requestId,
            String bloodGroup,
            int units,
            String bloodBankName) {

        validateRecipientId(
                hospitalId,
                "Hospital ID"
        );

        validateReferenceId(
                requestId,
                "Blood Request ID"
        );

        validateBloodGroup(
                bloodGroup
        );

        validateUnits(
                units
        );

        if (bloodBankName == null ||
                bloodBankName.trim().isEmpty()) {

            bloodBankName =
                    "Blood Bank";
        }

        String title =
                "Blood Request Rejected";

        String message =
                "Your request for "
                        + units
                        + " unit(s) of "
                        + bloodGroup
                        + " blood has been rejected by "
                        + bloodBankName
                        + ".";

        return createNotification(
                title,
                message,
                NotificationType.REQUEST_REJECTED,
                NotificationPriority.HIGH,
                NotificationChannel.IN_APP,
                RecipientType.HOSPITAL,
                hospitalId,
                "BLOOD_REQUEST",
                requestId
        );
    }


    // ==========================================================
    // DONOR ACCEPTED EMERGENCY REQUEST
    // ==========================================================

    @Transactional
    public Notification notifyHospitalDonorAccepted(
            Long hospitalId,
            Long requestId,
            String bloodGroup,
            int units,
            String donorName) {

        validateRecipientId(
                hospitalId,
                "Hospital ID"
        );

        validateReferenceId(
                requestId,
                "Emergency Request ID"
        );

        validateBloodGroup(
                bloodGroup
        );

        validateUnits(
                units
        );

        if (donorName == null ||
                donorName.trim().isEmpty()) {

            donorName =
                    "A donor";
        }

        String title =
                "Donor Accepted Emergency Request";

        String message =
                donorName
                        + " has accepted your emergency blood request for "
                        + units
                        + " unit(s) of "
                        + bloodGroup
                        + " blood.";

        return createNotification(
                title,
                message,
                NotificationType.REQUEST_ACCEPTED,
                NotificationPriority.HIGH,
                NotificationChannel.IN_APP,
                RecipientType.HOSPITAL,
                hospitalId,
                "EMERGENCY_REQUEST",
                requestId
        );
    }


    // ==========================================================
    // DONOR DECLINED EMERGENCY REQUEST
    // ==========================================================

    @Transactional
    public Notification notifyHospitalDonorDeclined(
            Long hospitalId,
            Long requestId,
            String bloodGroup,
            int units,
            String donorName) {

        validateRecipientId(
                hospitalId,
                "Hospital ID"
        );

        validateReferenceId(
                requestId,
                "Emergency Request ID"
        );

        validateBloodGroup(
                bloodGroup
        );

        validateUnits(
                units
        );

        if (donorName == null ||
                donorName.trim().isEmpty()) {

            donorName =
                    "A donor";
        }

        String title =
                "Donor Rejected Emergency Request";

        String message =
                donorName
                        + " has rejected your emergency blood request for "
                        + units
                        + " unit(s) of "
                        + bloodGroup
                        + " blood.";

        return createNotification(
                title,
                message,
                NotificationType.REQUEST_REJECTED,
                NotificationPriority.MEDIUM,
                NotificationChannel.IN_APP,
                RecipientType.HOSPITAL,
                hospitalId,
                "EMERGENCY_REQUEST",
                requestId
        );
    }


    // ==========================================================
    // DONOR ACCEPTED - EMAIL NOTIFICATION
    // ==========================================================
    //
    // This method sends an email when the hospital email
    // address is supplied by the calling service.
    //
    // ==========================================================

    @Transactional
    public void sendHospitalDonorAcceptedEmail(
            String hospitalEmail,
            Long requestId,
            String bloodGroup,
            int units,
            String donorName,
            String donorPhone) {

        validateReferenceId(
                requestId,
                "Emergency Request ID"
        );

        validateBloodGroup(
                bloodGroup
        );

        validateUnits(
                units
        );

        if (hospitalEmail == null ||
                hospitalEmail.trim().isEmpty()) {

            return;
        }

        if (donorName == null ||
                donorName.trim().isEmpty()) {

            donorName =
                    "A donor";
        }

        if (donorPhone == null ||
                donorPhone.trim().isEmpty()) {

            donorPhone =
                    "Not available";
        }

        String subject =
                "Donor Accepted Emergency Blood Request";

        String message =
                donorName
                        + " has accepted your emergency blood request.\n\n"
                        + "Blood Group: "
                        + bloodGroup
                        + "\n"
                        + "Required Units: "
                        + units
                        + "\n"
                        + "Donor Contact Number: "
                        + donorPhone
                        + "\n\n"
                        + "Emergency Request ID: "
                        + requestId;

        emailService.sendEmail(
                hospitalEmail,
                subject,
                message
        );
    }


    // ==========================================================
    // GET ALL ACTIVE NOTIFICATIONS
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification> getAllNotifications() {

        return notificationRepository
                .findByActiveTrue();
    }


    // ==========================================================
    // GET NOTIFICATION BY ID
    // ==========================================================

    @Transactional(readOnly = true)
    public Notification getNotificationById(
            Long id) {

        validateId(id);

        return notificationRepository
                .findById(id)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Notification not found with ID : "
                                        + id
                        )
                );
    }


    // ==========================================================
    // GET ACTIVE NOTIFICATION BY ID
    // ==========================================================

    @Transactional(readOnly = true)
    public Notification getActiveNotificationById(
            Long id) {

        validateId(id);

        return notificationRepository
                .findById(id)
                .filter(Notification::getActive)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Active notification not found with ID : "
                                        + id
                        )
                );
    }


    // ==========================================================
    // GET BY RECIPIENT
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getNotificationsByRecipient(
            RecipientType recipientType,
            Long recipientId) {

        validateRecipient(
                recipientType,
                recipientId
        );

        return notificationRepository
                .findByRecipientTypeAndRecipientIdAndActiveTrue(
                        recipientType,
                        recipientId
                );
    }


    // ==========================================================
    // GET UNREAD
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getUnreadNotifications(
            RecipientType recipientType,
            Long recipientId) {

        validateRecipient(
                recipientType,
                recipientId
        );

        return notificationRepository
                .findByRecipientTypeAndRecipientIdAndIsReadFalseAndActiveTrue(
                        recipientType,
                        recipientId
                );
    }


    // ==========================================================
    // GET READ
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getReadNotifications(
            RecipientType recipientType,
            Long recipientId) {

        validateRecipient(
                recipientType,
                recipientId
        );

        return notificationRepository
                .findByRecipientTypeAndRecipientIdAndIsReadTrueAndActiveTrue(
                        recipientType,
                        recipientId
                );
    }


    // ==========================================================
    // GET BY TYPE
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getNotificationsByType(
            NotificationType notificationType) {

        if (notificationType == null) {

            throw new BadRequestException(
                    "Notification type cannot be null."
            );
        }

        return notificationRepository
                .findByNotificationTypeAndActiveTrue(
                        notificationType
                );
    }


    // ==========================================================
    // GET BY PRIORITY
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getNotificationsByPriority(
            NotificationPriority priority) {

        if (priority == null) {

            throw new BadRequestException(
                    "Notification priority cannot be null."
            );
        }

        return notificationRepository
                .findByPriorityAndActiveTrue(
                        priority
                );
    }


    // ==========================================================
    // GET BY CHANNEL
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getNotificationsByChannel(
            NotificationChannel channel) {

        if (channel == null) {

            throw new BadRequestException(
                    "Notification channel cannot be null."
            );
        }

        return notificationRepository
                .findByNotificationChannelAndActiveTrue(
                        channel
                );
    }


    // ==========================================================
    // GET LATEST
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getLatestNotifications() {

        return notificationRepository
                .findTop10ByActiveTrueOrderBySentAtDesc();
    }


    // ==========================================================
    // GET LATEST BY RECIPIENT
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getLatestNotificationsByRecipient(
            RecipientType recipientType,
            Long recipientId) {

        validateRecipient(
                recipientType,
                recipientId
        );

        return notificationRepository
                .findTop10ByRecipientTypeAndRecipientIdAndActiveTrueOrderBySentAtDesc(
                        recipientType,
                        recipientId
                );
    }


    // ==========================================================
    // GET BY REFERENCE
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getNotificationsByReference(
            String referenceType,
            Long referenceId) {

        if (referenceType == null ||
                referenceType.trim().isEmpty()) {

            throw new BadRequestException(
                    "Reference Type is required."
            );
        }

        validateReferenceId(
                referenceId,
                "Reference ID"
        );

        return notificationRepository
                .findByReferenceTypeAndReferenceIdAndActiveTrue(
                        referenceType,
                        referenceId
                );
    }


    // ==========================================================
    // GET EXPIRED
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getExpiredNotifications() {

        return notificationRepository
                .findByExpiresAtBeforeAndActiveTrue(
                        LocalDateTime.now()
                );
    }


    // ==========================================================
    // MARK AS READ
    // ==========================================================

    @Transactional
    public Notification markAsRead(
            Long id) {

        Notification notification =
                getActiveNotificationById(id);

        if (Boolean.TRUE.equals(
                notification.getIsRead())) {

            return notification;
        }

        notification.setIsRead(true);

        notification.setReadAt(
                LocalDateTime.now()
        );

        return notificationRepository.save(
                notification
        );
    }


    // ==========================================================
    // MARK ALL AS READ
    // ==========================================================

    @Transactional
    public int markAllAsRead(
            RecipientType recipientType,
            Long recipientId) {

        validateRecipient(
                recipientType,
                recipientId
        );

        List<Notification> notifications =
                notificationRepository
                        .findByRecipientTypeAndRecipientIdAndIsReadFalseAndActiveTrue(
                                recipientType,
                                recipientId
                        );

        if (notifications.isEmpty()) {

            return 0;
        }

        LocalDateTime now =
                LocalDateTime.now();

        for (Notification notification :
                notifications) {

            notification.setIsRead(true);

            notification.setReadAt(now);
        }

        notificationRepository.saveAll(
                notifications
        );

        return notifications.size();
    }


    // ==========================================================
    // SOFT DELETE
    // ==========================================================

    @Transactional
    public void deleteNotification(
            Long id) {

        Notification notification =
                getActiveNotificationById(id);

        notification.setActive(false);

        notificationRepository.save(
                notification
        );
    }


    // ==========================================================
    // DASHBOARD STATISTICS
    // ==========================================================

    @Transactional(readOnly = true)
    public long getNotificationCount() {

        return notificationRepository
                .countByActiveTrue();
    }


    // ==========================================================
    // UNREAD COUNT
    // ==========================================================

    @Transactional(readOnly = true)
    public long getUnreadNotificationCount() {

        return notificationRepository
                .countByIsReadFalseAndActiveTrue();
    }


    // ==========================================================
    // COUNT BY TYPE
    // ==========================================================

    @Transactional(readOnly = true)
    public long getNotificationCountByType(
            NotificationType notificationType) {

        if (notificationType == null) {

            throw new BadRequestException(
                    "Notification type cannot be null."
            );
        }

        return notificationRepository
                .countByNotificationTypeAndActiveTrue(
                        notificationType
                );
    }


    // ==========================================================
    // COUNT BY PRIORITY
    // ==========================================================

    @Transactional(readOnly = true)
    public long getNotificationCountByPriority(
            NotificationPriority priority) {

        if (priority == null) {

            throw new BadRequestException(
                    "Notification priority cannot be null."
            );
        }

        return notificationRepository
                .countByPriorityAndActiveTrue(
                        priority
                );
    }


    // ==========================================================
    // TOTAL NOTIFICATIONS
    // ==========================================================

    @Transactional(readOnly = true)
    public Long getTotalNotifications() {

        return notificationRepository
                .getTotalNotifications();
    }


    // ==========================================================
    // EMERGENCY NOTIFICATIONS
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getEmergencyNotifications() {

        return notificationRepository
                .getEmergencyNotifications();
    }


    // ==========================================================
    // LOW STOCK NOTIFICATIONS
    // ==========================================================

    @Transactional(readOnly = true)
    public List<Notification>
    getLowStockNotifications() {

        return notificationRepository
                .getLowStockNotifications();
    }


    // ==========================================================
    // VALIDATE NOTIFICATION
    // ==========================================================

    private void validateNotification(
            Notification notification) {

        if (notification == null) {

            throw new BadRequestException(
                    "Notification cannot be null."
            );
        }

        if (notification.getTitle() == null ||
                notification.getTitle()
                        .trim()
                        .isEmpty()) {

            throw new BadRequestException(
                    "Notification title is required."
            );
        }

        if (notification.getMessage() == null ||
                notification.getMessage()
                        .trim()
                        .isEmpty()) {

            throw new BadRequestException(
                    "Notification message is required."
            );
        }

        if (notification.getNotificationType() == null) {

            throw new BadRequestException(
                    "Notification type is required."
            );
        }

        if (notification.getRecipientType() == null) {

            throw new BadRequestException(
                    "Notification recipient type is required."
            );
        }

        if (notification.getRecipientId() == null ||
                notification.getRecipientId() <= 0) {

            throw new BadRequestException(
                    "Valid notification recipient ID is required."
            );
        }
    }


    // ==========================================================
    // VALIDATE RECIPIENT
    // ==========================================================

    private void validateRecipient(
            RecipientType recipientType,
            Long recipientId) {

        if (recipientType == null) {

            throw new BadRequestException(
                    "Recipient Type cannot be null."
            );
        }

        validateRecipientId(
                recipientId,
                "Recipient ID"
        );
    }


    // ==========================================================
    // VALIDATE RECIPIENT ID
    // ==========================================================

    private void validateRecipientId(
            Long recipientId,
            String fieldName) {

        if (recipientId == null ||
                recipientId <= 0) {

            throw new BadRequestException(
                    "Invalid " + fieldName + "."
            );
        }
    }


    // ==========================================================
    // VALIDATE REFERENCE ID
    // ==========================================================

    private void validateReferenceId(
            Long referenceId,
            String fieldName) {

        if (referenceId == null ||
                referenceId <= 0) {

            throw new BadRequestException(
                    "Invalid " + fieldName + "."
            );
        }
    }


    // ==========================================================
    // VALIDATE BLOOD GROUP
    // ==========================================================

    private void validateBloodGroup(
            String bloodGroup) {

        if (bloodGroup == null ||
                bloodGroup.trim().isEmpty()) {

            throw new BadRequestException(
                    "Blood Group is required for notification."
            );
        }
    }


    // ==========================================================
    // VALIDATE UNITS
    // ==========================================================

    private void validateUnits(
            int units) {

        if (units <= 0) {

            throw new BadRequestException(
                    "Units must be greater than zero."
            );
        }
    }


    // ==========================================================
    // VALIDATE ID
    // ==========================================================

    private void validateId(
            Long id) {

        if (id == null ||
                id <= 0) {

            throw new BadRequestException(
                    "Invalid Notification ID."
            );
        }
    }
    // ==========================================================
// NOTIFY DONOR FOR BLOOD REQUEST
// ==========================================================

    @Transactional
    public Notification notifyDonorForBloodRequest(

            Long donorId,

            Long bloodRequestId,

            String bloodGroup,

            int unitsRequired,

            String patientName,

            String hospitalName,

            LocalDate requiredDate) {


        // ======================================================
        // VALIDATE DONOR ID
        // ======================================================

        validateRecipientId(
                donorId,
                "Donor ID"
        );


        // ======================================================
        // VALIDATE BLOOD REQUEST ID
        // ======================================================

        validateReferenceId(
                bloodRequestId,
                "Blood Request ID"
        );


        // ======================================================
        // VALIDATE BLOOD GROUP
        // ======================================================

        if (bloodGroup == null ||
                bloodGroup.trim().isEmpty()) {

            throw new BadRequestException(
                    "Blood Group is required for notification."
            );
        }


        // ======================================================
        // VALIDATE UNITS
        // ======================================================

        if (unitsRequired <= 0) {

            throw new BadRequestException(
                    "Units must be greater than zero."
            );
        }


        // ======================================================
        // DEFAULT PATIENT NAME
        // ======================================================

        if (patientName == null ||
                patientName.trim().isEmpty()) {

            patientName = "A patient";
        }


        // ======================================================
        // DEFAULT HOSPITAL NAME
        // ======================================================

        if (hospitalName == null ||
                hospitalName.trim().isEmpty()) {

            hospitalName = "Hospital";
        }


        // ======================================================
        // TITLE
        // ======================================================

        String title =
                "New Blood Request Available";


        // ======================================================
        // MESSAGE
        // ======================================================

        String message =
                "Hospital "
                        + hospitalName
                        + " needs "
                        + unitsRequired
                        + " unit(s) of "
                        + bloodGroup
                        + " blood for "
                        + patientName
                        + "."
                        + "\nRequired Date: "
                        + (
                        requiredDate != null
                                ? requiredDate
                                : "Not specified"
                )
                        + "\nPlease log in to your account to view details and respond.";


        // ======================================================
        // CREATE NOTIFICATION
        // ======================================================

        return createNotification(

                title,

                message,

                NotificationType.EMERGENCY_REQUEST,

                NotificationPriority.HIGH,

                NotificationChannel.IN_APP,

                RecipientType.DONOR,

                donorId,

                "BLOOD_REQUEST",

                bloodRequestId
        );
    }
    // ==========================================================
// NOTIFY BLOOD BANK - BLOOD AVAILABLE
// ==========================================================
//
// Hospital creates a blood request.
// A suitable Blood Bank has sufficient inventory.
//
// This sends an email ONLY to the matched Blood Bank.
//
// ==========================================================

    @Transactional
    public void sendBloodRequestToBloodBankEmail(
            String bloodBankEmail,
            String bloodBankName,
            Long bloodRequestId,
            String bloodGroup,
            int unitsRequired,
            String hospitalName,
            String hospitalEmail,
            String hospitalPhoneNumber) {

        // ======================================================
        // VALIDATE REQUEST ID
        // ======================================================

        validateReferenceId(
                bloodRequestId,
                "Blood Request ID"
        );

        // ======================================================
        // VALIDATE BLOOD GROUP
        // ======================================================

        validateBloodGroup(
                bloodGroup
        );

        // ======================================================
        // VALIDATE UNITS
        // ======================================================

        validateUnits(
                unitsRequired
        );

        // ======================================================
        // BLOOD BANK EMAIL REQUIRED
        // ======================================================

        if (bloodBankEmail == null ||
                bloodBankEmail.trim().isEmpty()) {

            return;
        }

        // ======================================================
        // DEFAULT VALUES
        // ======================================================

        if (bloodBankName == null ||
                bloodBankName.trim().isEmpty()) {

            bloodBankName = "Blood Bank";
        }

        if (hospitalName == null ||
                hospitalName.trim().isEmpty()) {

            hospitalName = "Hospital";
        }

        if (hospitalEmail == null ||
                hospitalEmail.trim().isEmpty()) {

            hospitalEmail = "Not available";
        }

        if (hospitalPhoneNumber == null ||
                hospitalPhoneNumber.trim().isEmpty()) {

            hospitalPhoneNumber = "Not available";
        }

        // ======================================================
        // EMAIL SUBJECT
        // ======================================================

        String subject =
                "New Blood Request - "
                        + hospitalName;

        // ======================================================
        // EMAIL MESSAGE
        // ======================================================

        String message =
                "A new blood request has been submitted.\n\n"

                        + "Blood Request ID: "
                        + bloodRequestId
                        + "\n"

                        + "Blood Group: "
                        + bloodGroup
                        + "\n"

                        + "Required Units: "
                        + unitsRequired
                        + "\n\n"

                        + "Hospital Name: "
                        + hospitalName
                        + "\n"

                        + "Hospital Email: "
                        + hospitalEmail
                        + "\n"

                        + "Hospital Contact Number: "
                        + hospitalPhoneNumber
                        + "\n\n"

                        + "Please log in to your Blood Bank account "
                        + "to review and respond to this blood request.";

        // ======================================================
        // SEND EMAIL
        // ======================================================

        emailService.sendEmail(
                bloodBankEmail,
                subject,
                message
        );
    }

    // ==========================================================
// BLOOD REQUEST AVAILABLE - BLOOD BANK
// ==========================================================
//
// Called when a suitable Blood Bank has sufficient inventory.
//
// Recipient:
// BLOOD_BANK
//
// Purpose:
// Creates an unread IN_APP notification so the
// Blood Bank bell badge increases.
//
// ==========================================================

    @Transactional
    public Notification notifyBloodBankForBloodRequest(
            Long bloodBankId,
            Long requestId,
            String bloodGroup,
            int unitsRequired,
            String hospitalName) {

        // ======================================================
        // VALIDATE BLOOD BANK ID
        // ======================================================

        validateRecipientId(
                bloodBankId,
                "Blood Bank ID"
        );

        // ======================================================
        // VALIDATE REQUEST ID
        // ======================================================

        validateReferenceId(
                requestId,
                "Blood Request ID"
        );

        // ======================================================
        // VALIDATE BLOOD GROUP
        // ======================================================

        if (bloodGroup == null ||
                bloodGroup.trim().isEmpty()) {

            throw new BadRequestException(
                    "Blood Group is required for notification."
            );
        }

        // ======================================================
        // VALIDATE UNITS
        // ======================================================

        if (unitsRequired <= 0) {

            throw new BadRequestException(
                    "Units must be greater than zero."
            );
        }

        // ======================================================
        // DEFAULT HOSPITAL NAME
        // ======================================================

        if (hospitalName == null ||
                hospitalName.trim().isEmpty()) {

            hospitalName = "Hospital";
        }

        // ======================================================
        // NOTIFICATION TITLE
        // ======================================================

        String title =
                "New Blood Request";

        // ======================================================
        // NOTIFICATION MESSAGE
        // ======================================================

        String message =
                hospitalName
                        + " has requested "
                        + unitsRequired
                        + " unit(s) of "
                        + bloodGroup
                        + " blood."
                        + "\nBlood Request ID: "
                        + requestId
                        + "\nPlease log in to your Blood Bank account "
                        + "to review and respond.";

        // ======================================================
        // CREATE IN-APP NOTIFICATION
        // ======================================================

        return createNotification(

                title,

                message,

                NotificationType.EMERGENCY_REQUEST,

                NotificationPriority.HIGH,

                NotificationChannel.IN_APP,

                RecipientType.BLOOD_BANK,

                bloodBankId,

                "BLOOD_REQUEST",

                requestId
        );
    }

}