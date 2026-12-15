import 'package:flutter/material.dart';

import '../models/notification_model.dart';
import '../models/hospital_profile_response.dart';

import '../repositories/hospital_repository.dart';
import '../services/notification_api_service.dart';

class HospitalNotificationProvider
    extends ChangeNotifier {

  // ==========================================
  // SERVICES
  // ==========================================

  final HospitalRepository _hospitalRepository =
  HospitalRepository();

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
  //
  // IMPORTANT:
  // Count only unread notifications.
  // The actual notification list contains
  // both read and unread notifications.
  // ==========================================

  int get unreadCount =>
      _notifications
          .where(
            (notification) =>
        !notification.isRead,
      )
          .length;


  // ==========================================
  // LOAD ALL HOSPITAL NOTIFICATIONS
  //
  // Notifications stay visible even after
  // being marked as read.
  // ==========================================

  Future<void> loadNotifications() async {

    try {

      _isLoading = true;

      _error = null;

      notifyListeners();


      // ========================================
      // GET CURRENT HOSPITAL PROFILE
      // ========================================

      final HospitalProfileResponse profile =
      await _hospitalRepository
          .getMyHospitalProfile();


      final int hospitalId =
          profile.id;


      debugPrint(
        "==========================================",
      );

      debugPrint(
        "HOSPITAL NOTIFICATIONS",
      );

      debugPrint(
        "Hospital ID: $hospitalId",
      );

      debugPrint(
        "Loading ALL notifications",
      );

      debugPrint(
        "==========================================",
      );


      // ========================================
      // GET ALL NOTIFICATIONS
      //
      // NOT unread-only.
      // ========================================

      _notifications =
      await _notificationApiService
          .getHospitalNotifications(
        hospitalId,
      );


      // ========================================
      // OPTIONAL:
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
        "Hospital Notification Error: $e",
      );

    } finally {

      _isLoading = false;

      notifyListeners();
    }
  }


  // ==========================================
  // MARK AS READ
  //
  // IMPORTANT:
  // Notification is NOT removed.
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
        "Mark notification read error: $e",
      );
    }
  }
}