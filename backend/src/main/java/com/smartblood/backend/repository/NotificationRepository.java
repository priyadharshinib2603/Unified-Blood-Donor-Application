package com.smartblood.backend.repository;

import com.smartblood.backend.entity.Notification;
import com.smartblood.backend.enums.RecipientType;
import com.smartblood.backend.enums.common.NotificationChannel;
import com.smartblood.backend.enums.common.NotificationPriority;
import com.smartblood.backend.enums.common.NotificationType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface NotificationRepository
        extends JpaRepository<Notification, Long> {

    // ==========================================================
    // ACTIVE NOTIFICATIONS
    // ==========================================================

    List<Notification> findByActiveTrue();

    // ==========================================================
    // RECIPIENT
    // ==========================================================

    List<Notification>
    findByRecipientTypeAndRecipientIdAndActiveTrue(
            RecipientType recipientType,
            Long recipientId
    );

    // ==========================================================
    // UNREAD
    // ==========================================================

    List<Notification>
    findByRecipientTypeAndRecipientIdAndIsReadFalseAndActiveTrue(
            RecipientType recipientType,
            Long recipientId
    );

    // ==========================================================
    // READ
    // ==========================================================

    List<Notification>
    findByRecipientTypeAndRecipientIdAndIsReadTrueAndActiveTrue(
            RecipientType recipientType,
            Long recipientId
    );

    // ==========================================================
    // TYPE
    // ==========================================================

    List<Notification>
    findByNotificationTypeAndActiveTrue(
            NotificationType notificationType
    );

    // ==========================================================
    // PRIORITY
    // ==========================================================

    List<Notification>
    findByPriorityAndActiveTrue(
            NotificationPriority priority
    );

    // ==========================================================
    // CHANNEL
    // ==========================================================

    List<Notification>
    findByNotificationChannelAndActiveTrue(
            NotificationChannel channel
    );

    // ==========================================================
    // LATEST
    // ==========================================================

    List<Notification>
    findTop10ByActiveTrueOrderBySentAtDesc();

    // ==========================================================
    // LATEST BY RECIPIENT
    // ==========================================================

    List<Notification>
    findTop10ByRecipientTypeAndRecipientIdAndActiveTrueOrderBySentAtDesc(
            RecipientType recipientType,
            Long recipientId
    );

    // ==========================================================
    // REFERENCE
    // ==========================================================

    List<Notification>
    findByReferenceTypeAndReferenceIdAndActiveTrue(
            String referenceType,
            Long referenceId
    );

    // ==========================================================
    // EXPIRED
    // ==========================================================

    List<Notification>
    findByExpiresAtBeforeAndActiveTrue(
            LocalDateTime dateTime
    );

    // ==========================================================
    // COUNT
    // ==========================================================

    long countByActiveTrue();

    long countByIsReadFalseAndActiveTrue();

    long countByNotificationTypeAndActiveTrue(
            NotificationType notificationType
    );

    long countByPriorityAndActiveTrue(
            NotificationPriority priority
    );

    // ==========================================================
    // TOTAL
    // ==========================================================

    @Query("""
        SELECT COUNT(n)
        FROM Notification n
        WHERE n.active = true
    """)
    Long getTotalNotifications();

    // ==========================================================
    // EMERGENCY
    // ==========================================================

    @Query("""
        SELECT n
        FROM Notification n
        WHERE n.active = true
        AND n.notificationType = 'EMERGENCY'
        ORDER BY n.sentAt DESC
    """)
    List<Notification> getEmergencyNotifications();

    // ==========================================================
    // LOW STOCK
    // ==========================================================

    @Query("""
        SELECT n
        FROM Notification n
        WHERE n.active = true
        AND n.notificationType = 'LOW_STOCK'
        ORDER BY n.sentAt DESC
    """)
    List<Notification> getLowStockNotifications();
}