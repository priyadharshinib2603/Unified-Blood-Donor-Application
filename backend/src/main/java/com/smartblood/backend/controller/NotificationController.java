package com.smartblood.backend.controller;

import com.smartblood.backend.entity.Notification;
import com.smartblood.backend.enums.common.NotificationChannel;
import com.smartblood.backend.enums.common.NotificationPriority;
import com.smartblood.backend.enums.common.NotificationType;
import com.smartblood.backend.enums.RecipientType;
import com.smartblood.backend.service.notification.NotificationService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/notifications")
public class NotificationController {

    private final NotificationService notificationService;

    public NotificationController(
            NotificationService notificationService) {

        this.notificationService = notificationService;
    }

    // ==========================================================
    // CREATE NOTIFICATION
    // ==========================================================

    @PostMapping
    public ResponseEntity<Notification> createNotification(
            @RequestBody Notification notification) {

        return ResponseEntity.ok(
                notificationService.createNotification(notification)
        );
    }

    // ==========================================================
    // GET ALL NOTIFICATIONS
    // ==========================================================

    @GetMapping
    public ResponseEntity<List<Notification>> getAllNotifications() {

        return ResponseEntity.ok(
                notificationService.getAllNotifications()
        );
    }

    // ==========================================================
    // GET NOTIFICATION BY ID
    // ==========================================================

    @GetMapping("/{id}")
    public ResponseEntity<Notification> getNotificationById(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                notificationService.getNotificationById(id)
        );
    }

    // ==========================================================
    // GET NOTIFICATIONS BY RECIPIENT
    // ==========================================================

    @GetMapping("/recipient/{recipientType}/{recipientId}")
    public ResponseEntity<List<Notification>>
    getNotificationsByRecipient(

            @PathVariable RecipientType recipientType,
            @PathVariable Long recipientId) {

        return ResponseEntity.ok(
                notificationService.getNotificationsByRecipient(
                        recipientType,
                        recipientId
                )
        );
    }

    // ==========================================================
    // GET UNREAD NOTIFICATIONS
    // ==========================================================

    @GetMapping("/unread/{recipientType}/{recipientId}")
    public ResponseEntity<List<Notification>>
    getUnreadNotifications(

            @PathVariable RecipientType recipientType,
            @PathVariable Long recipientId) {

        return ResponseEntity.ok(
                notificationService.getUnreadNotifications(
                        recipientType,
                        recipientId
                )
        );
    }

    // ==========================================================
    // GET READ NOTIFICATIONS
    // ==========================================================

    @GetMapping("/read/{recipientType}/{recipientId}")
    public ResponseEntity<List<Notification>>
    getReadNotifications(

            @PathVariable RecipientType recipientType,
            @PathVariable Long recipientId) {

        return ResponseEntity.ok(
                notificationService.getReadNotifications(
                        recipientType,
                        recipientId
                )
        );
    }

    // ==========================================================
    // GET NOTIFICATIONS BY TYPE
    // ==========================================================

    @GetMapping("/type/{notificationType}")
    public ResponseEntity<List<Notification>>
    getNotificationsByType(
            @PathVariable NotificationType notificationType) {

        return ResponseEntity.ok(
                notificationService.getNotificationsByType(
                        notificationType
                )
        );
    }

    // ==========================================================
    // GET NOTIFICATIONS BY PRIORITY
    // ==========================================================

    @GetMapping("/priority/{priority}")
    public ResponseEntity<List<Notification>>
    getNotificationsByPriority(
            @PathVariable NotificationPriority priority) {

        return ResponseEntity.ok(
                notificationService.getNotificationsByPriority(
                        priority
                )
        );
    }

    // ==========================================================
    // GET NOTIFICATIONS BY CHANNEL
    // ==========================================================

    @GetMapping("/channel/{channel}")
    public ResponseEntity<List<Notification>>
    getNotificationsByChannel(
            @PathVariable NotificationChannel channel) {

        return ResponseEntity.ok(
                notificationService.getNotificationsByChannel(
                        channel
                )
        );
    }

    // ==========================================================
    // GET NOTIFICATIONS BY REFERENCE
    // ==========================================================

    @GetMapping("/reference/{referenceType}/{referenceId}")
    public ResponseEntity<List<Notification>>
    getNotificationsByReference(

            @PathVariable String referenceType,
            @PathVariable Long referenceId) {

        return ResponseEntity.ok(
                notificationService.getNotificationsByReference(
                        referenceType,
                        referenceId
                )
        );
    }

    // ==========================================================
    // GET LATEST NOTIFICATIONS
    // ==========================================================

    @GetMapping("/latest")
    public ResponseEntity<List<Notification>>
    getLatestNotifications() {

        return ResponseEntity.ok(
                notificationService.getLatestNotifications()
        );
    }

    // ==========================================================
    // GET LATEST BY RECIPIENT
    // ==========================================================

    @GetMapping("/latest/{recipientType}/{recipientId}")
    public ResponseEntity<List<Notification>>
    getLatestNotificationsByRecipient(

            @PathVariable RecipientType recipientType,
            @PathVariable Long recipientId) {

        return ResponseEntity.ok(
                notificationService
                        .getLatestNotificationsByRecipient(
                                recipientType,
                                recipientId
                        )
        );
    }

    // ==========================================================
    // GET EXPIRED NOTIFICATIONS
    // ==========================================================

    @GetMapping("/expired")
    public ResponseEntity<List<Notification>>
    getExpiredNotifications() {

        return ResponseEntity.ok(
                notificationService.getExpiredNotifications()
        );
    }

    // ==========================================================
    // GET EMERGENCY NOTIFICATIONS
    // ==========================================================

    @GetMapping("/emergency")
    public ResponseEntity<List<Notification>>
    getEmergencyNotifications() {

        return ResponseEntity.ok(
                notificationService.getEmergencyNotifications()
        );
    }

    // ==========================================================
    // GET LOW STOCK NOTIFICATIONS
    // ==========================================================

    @GetMapping("/low-stock")
    public ResponseEntity<List<Notification>>
    getLowStockNotifications() {

        return ResponseEntity.ok(
                notificationService.getLowStockNotifications()
        );
    }

    // ==========================================================
    // MARK NOTIFICATION AS READ
    // ==========================================================

    @PutMapping("/read/{id}")
    public ResponseEntity<Notification>
    markAsRead(@PathVariable Long id) {

        return ResponseEntity.ok(
                notificationService.markAsRead(id)
        );
    }

    // ==========================================================
    // DELETE NOTIFICATION
    // ==========================================================

    @DeleteMapping("/{id}")
    public ResponseEntity<String>
    deleteNotification(@PathVariable Long id) {

        notificationService.deleteNotification(id);

        return ResponseEntity.ok(
                "Notification deleted successfully."
        );
    }

    // ==========================================================
    // DASHBOARD - TOTAL COUNT
    // ==========================================================

    @GetMapping("/count")
    public ResponseEntity<Long>
    getNotificationCount() {

        return ResponseEntity.ok(
                notificationService.getNotificationCount()
        );
    }

    // ==========================================================
    // DASHBOARD - UNREAD COUNT
    // ==========================================================

    @GetMapping("/unread/count")
    public ResponseEntity<Long>
    getUnreadNotificationCount() {

        return ResponseEntity.ok(
                notificationService.getUnreadNotificationCount()
        );
    }

    // ==========================================================
    // COUNT BY TYPE
    // ==========================================================

    @GetMapping("/count/type/{notificationType}")
    public ResponseEntity<Long>
    getNotificationCountByType(
            @PathVariable NotificationType notificationType) {

        return ResponseEntity.ok(
                notificationService
                        .getNotificationCountByType(
                                notificationType
                        )
        );
    }

    // ==========================================================
    // COUNT BY PRIORITY
    // ==========================================================

    @GetMapping("/count/priority/{priority}")
    public ResponseEntity<Long>
    getNotificationCountByPriority(
            @PathVariable NotificationPriority priority) {

        return ResponseEntity.ok(
                notificationService
                        .getNotificationCountByPriority(
                                priority
                        )
        );
    }

    // ==========================================================
    // TOTAL NOTIFICATIONS
    // ==========================================================

    @GetMapping("/total")
    public ResponseEntity<Long>
    getTotalNotifications() {

        return ResponseEntity.ok(
                notificationService.getTotalNotifications()
        );
    }
}