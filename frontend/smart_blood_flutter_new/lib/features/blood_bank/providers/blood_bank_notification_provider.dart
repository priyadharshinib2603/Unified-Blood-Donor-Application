import 'package:flutter/foundation.dart';

import '../../hospital/models/notification_model.dart';
import '../../hospital/services/notification_api_service.dart';

class BloodBankNotificationProvider extends ChangeNotifier {

  // ==========================================
  // SERVICE
  // ==========================================

  final NotificationApiService _notificationApiService =
  NotificationApiService();

  // ==========================================
  // STATE
  // ==========================================

  List<NotificationModel> _notifications = [];

  bool _isLoading = false;

  String? _error;

  // ==========================================
  // GETTERS
  // ==========================================

  List<NotificationModel> get notifications =>
      _notifications;

  bool get isLoading =>
      _isLoading;

  String? get error =>
      _error;

  // ==========================================
  // UNREAD COUNT
  // ==========================================

  int get unreadCount =>
      _notifications
          .where(
            (notification) =>
        !notification.isRead,
      )
          .length;

  // ==========================================
  // LOAD BLOOD BANK NOTIFICATIONS
  // ==========================================

  Future<void> loadNotifications(
      int bloodBankId,
      ) async {

    try {

      _isLoading = true;

      _error = null;

      notifyListeners();

      debugPrint(
        "==========================================",
      );

      debugPrint(
        "BLOOD BANK NOTIFICATIONS",
      );

      debugPrint(
        "Blood Bank ID: $bloodBankId",
      );

      debugPrint(
        "Loading ALL notifications",
      );

      debugPrint(
        "==========================================",
      );

      // ========================================
      // GET NOTIFICATIONS
      // ========================================

      _notifications =
      await _notificationApiService
          .getBloodBankNotifications(
        bloodBankId,
      );

      // ========================================
      // SORT NEWEST FIRST
      // ========================================

      _notifications.sort(
            (a, b) =>
            b.sentAt.compareTo(
              a.sentAt,
            ),
      );

      debugPrint(
        "Total Notifications: "
            "${_notifications.length}",
      );

      debugPrint(
        "Unread Notifications: "
            "$unreadCount",
      );

    } catch (e) {

      _error = e.toString();

      debugPrint(
        "Blood Bank Notification Error: $e",
      );

    } finally {

      _isLoading = false;

      notifyListeners();
    }
  }

  // ==========================================
  // MARK AS READ
  // ==========================================

  Future<void> markAsRead(
      int notificationId,
      ) async {

    try {

      await _notificationApiService
          .markAsRead(
        notificationId,
      );

      // ========================================
      // UPDATE LOCAL NOTIFICATION
      // ========================================

      final int index =
      _notifications.indexWhere(
            (notification) =>
        notification.id ==
            notificationId,
      );

      if (index != -1) {

        final NotificationModel old =
        _notifications[index];

        _notifications[index] =
            NotificationModel(
              id: old.id,
              title: old.title,
              message: old.message,
              notificationType:
              old.notificationType,
              priority:
              old.priority,
              notificationChannel:
              old.notificationChannel,
              recipientType:
              old.recipientType,
              recipientId:
              old.recipientId,
              referenceId:
              old.referenceId,
              referenceType:
              old.referenceType,
              isRead: true,
              readAt: old.readAt,
              sentAt: old.sentAt,
              expiresAt: old.expiresAt,
              active: old.active,
              createdAt: old.createdAt,
              updatedAt: old.updatedAt,
            );

        notifyListeners();
      }

    } catch (e) {

      debugPrint(
        "Mark Blood Bank notification read error: $e",
      );
    }
  }
  // ==========================================================
  // MARK ALL NOTIFICATIONS AS READ
  //
  // IMPORTANT:
  // Notifications are NOT deleted.
  // Only the unread status is changed.
  // ==========================================================

  Future<void> markAllAsRead() async {

    try {

      // ------------------------------------------------------
      // UPDATE LOCAL NOTIFICATIONS
      // ------------------------------------------------------

      bool hasChanges = false;

      _notifications =
          _notifications.map((notification) {

            if (!notification.isRead) {

              hasChanges = true;

              return NotificationModel(
                id: notification.id,

                title: notification.title,

                message: notification.message,

                notificationType:
                notification.notificationType,

                priority:
                notification.priority,

                notificationChannel:
                notification.notificationChannel,

                recipientType:
                notification.recipientType,

                recipientId:
                notification.recipientId,

                referenceId:
                notification.referenceId,

                referenceType:
                notification.referenceType,

                isRead: true,

                readAt:
                notification.readAt,

                sentAt:
                notification.sentAt,

                expiresAt:
                notification.expiresAt,

                active:
                notification.active,

                createdAt:
                notification.createdAt,

                updatedAt:
                notification.updatedAt,
              );
            }

            return notification;

          }).toList();

      // ------------------------------------------------------
      // NOTIFY UI
      // ------------------------------------------------------

      if (hasChanges) {
        notifyListeners();
      }

      // ------------------------------------------------------
      // IMPORTANT
      //
      // Your current NotificationApiService only contains
      // markAsRead(notificationId).
      //
      // Therefore we mark each unread notification through
      // the existing API.
      // ------------------------------------------------------

      final unreadNotifications =
      _notifications
          .where(
            (notification) =>
        notification.isRead,
      )
          .toList();

      for (final notification
      in unreadNotifications) {

        try {

          await _notificationApiService
              .markAsRead(
            notification.id,
          );

        } catch (e) {

          debugPrint(
            "Failed to mark notification "
                "${notification.id} as read: $e",
          );
        }
      }

    } catch (e) {

      debugPrint(
        "Mark all notifications read error: $e",
      );
    }
  }
}