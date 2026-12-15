package com.smartblood.backend.entity;

import com.smartblood.backend.enums.common.NotificationChannel;
import com.smartblood.backend.enums.common.NotificationPriority;
import com.smartblood.backend.enums.common.NotificationType;
import com.smartblood.backend.enums.RecipientType;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "notifications")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Notification {

    // ==========================================================
    // PRIMARY KEY
    // ==========================================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // ==========================================================
    // NOTIFICATION DETAILS
    // ==========================================================

    @NotBlank(message = "Title is required")
    @Column(nullable = false)
    private String title;

    @NotBlank(message = "Message is required")
    @Column(nullable = false, length = 1000)
    private String message;

    @NotNull(message = "Notification Type is required")
    @Enumerated(EnumType.STRING)
    @Column(name = "notification_type", nullable = false)
    private NotificationType notificationType;

    @NotNull(message = "Notification Priority is required")
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private NotificationPriority priority;

    @NotNull(message = "Notification Channel is required")
    @Enumerated(EnumType.STRING)
    @Column(name = "notification_channel", nullable = false)
    private NotificationChannel notificationChannel;

    // ==========================================================
    // RECIPIENT DETAILS
    // ==========================================================

    @NotNull(message = "Recipient Type is required")
    @Enumerated(EnumType.STRING)
    @Column(name = "recipient_type", nullable = false)
    private RecipientType recipientType;

    @NotNull(message = "Recipient ID is required")
    @Column(name = "recipient_id", nullable = false)
    private Long recipientId;

    // ==========================================================
    // REFERENCE DETAILS
    // ==========================================================

    /*
     * Used to connect the notification with the
     * original business object.
     *
     * Example:
     *
     * referenceType = "BLOOD_REQUEST"
     * referenceId   = bloodRequest.getId()
     */

    @Column(name = "reference_id")
    private Long referenceId;

    @Column(name = "reference_type")
    private String referenceType;

    // ==========================================================
    // NOTIFICATION STATUS
    // ==========================================================

    @Column(name = "is_read", nullable = false)
    private Boolean isRead = false;

    @Column(name = "read_at")
    private LocalDateTime readAt;

    @Column(name = "sent_at", nullable = false)
    private LocalDateTime sentAt;

    @Column(name = "expires_at")
    private LocalDateTime expiresAt;

    @Column(nullable = false)
    private Boolean active = true;

    // ==========================================================
    // AUDIT FIELDS
    // ==========================================================

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    // ==========================================================
    // PRE PERSIST
    // ==========================================================

    @PrePersist
    protected void onCreate() {

        LocalDateTime now = LocalDateTime.now();

        createdAt = now;
        updatedAt = now;

        if (sentAt == null) {
            sentAt = now;
        }

        if (active == null) {
            active = true;
        }

        if (isRead == null) {
            isRead = false;
        }

        if (priority == null) {
            priority = NotificationPriority.MEDIUM;
        }

        if (notificationChannel == null) {
            notificationChannel = NotificationChannel.IN_APP;
        }
    }

    // ==========================================================
    // PRE UPDATE
    // ==========================================================

    @PreUpdate
    protected void onUpdate() {

        updatedAt = LocalDateTime.now();

        if (Boolean.TRUE.equals(isRead) && readAt == null) {
            readAt = LocalDateTime.now();
        }
    }
}