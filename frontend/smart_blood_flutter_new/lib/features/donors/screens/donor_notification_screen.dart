import 'package:flutter/material.dart';
import '../../hospital/models/notification_model.dart';
import '../../hospital/services/notification_api_service.dart';
import '../services/donor_profile_api_service.dart';

class DonorNotificationScreen extends StatefulWidget {
  const DonorNotificationScreen({
    super.key,
  });

  @override
  State<DonorNotificationScreen> createState() =>
      _DonorNotificationScreenState();
}

class _DonorNotificationScreenState
    extends State<DonorNotificationScreen> {

  // ==========================================================
  // SERVICES
  // ==========================================================

  final NotificationApiService _notificationApiService =
  NotificationApiService();

  final DonorProfileApiService _donorProfileApiService =
  DonorProfileApiService();

  // ==========================================================
  // STATE
  // ==========================================================

  List<NotificationModel> notifications = [];

  bool isLoading = true;

  String? errorMessage;

  int donorId = 0;

  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();

    loadNotifications();
  }

  // ==========================================================
  // LOAD DONOR + NOTIFICATIONS
  // ==========================================================

  Future<void> loadNotifications() async {

    if (mounted) {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });
    }

    try {

      // ======================================================
      // STEP 1:
      // GET LOGGED-IN DONOR PROFILE
      // ======================================================

      debugPrint(
        "==========================================",
      );

      debugPrint(
        "DONOR NOTIFICATION SCREEN",
      );

      debugPrint(
        "Loading logged-in donor profile...",
      );

      debugPrint(
        "==========================================",
      );

      final donorProfile =
      await _donorProfileApiService.getProfile();

      donorId = donorProfile.id;

      debugPrint(
        "Logged-in Donor ID: $donorId",
      );

      // ======================================================
      // STEP 2:
      // GET DONOR NOTIFICATIONS
      // ======================================================

      final List<NotificationModel> loadedNotifications =
      await _notificationApiService
          .getDonorNotifications(
        donorId,
      );

      // ======================================================
      // SORT NEWEST FIRST
      // ======================================================

      loadedNotifications.sort(
            (a, b) => b.sentAt.compareTo(
          a.sentAt,
        ),
      );

      // ======================================================
      // UPDATE UI
      // ======================================================

      if (!mounted) return;

      setState(() {
        notifications = loadedNotifications;
        isLoading = false;
        errorMessage = null;
      });

      debugPrint(
        "==========================================",
      );

      debugPrint(
        "DONOR NOTIFICATIONS LOADED",
      );

      debugPrint(
        "Donor ID: $donorId",
      );

      debugPrint(
        "Total Notifications: "
            "${notifications.length}",
      );

      debugPrint(
        "Unread Notifications: "
            "${notifications.where((n) => !n.isRead).length}",
      );

      debugPrint(
        "==========================================",
      );

    } catch (e) {

      debugPrint(
        "==========================================",
      );

      debugPrint(
        "DONOR NOTIFICATION ERROR",
      );

      debugPrint(
        "$e",
      );

      debugPrint(
        "==========================================",
      );

      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  // ==========================================================
  // MARK AS READ
  // ==========================================================

  Future<void> markNotificationAsRead(
      NotificationModel notification,
      ) async {

    if (notification.isRead) {
      return;
    }

    try {

      await _notificationApiService.markAsRead(
        notification.id,
      );

      // ======================================================
      // UPDATE LOCAL STATE
      // ======================================================

      final int index = notifications.indexWhere(
            (item) => item.id == notification.id,
      );

      if (index == -1) {
        return;
      }

      final NotificationModel old =
      notifications[index];

      setState(() {

        notifications[index] =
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

              // IMPORTANT
              isRead: true,

              readAt:
              DateTime.now().toIso8601String(),

              sentAt:
              old.sentAt,

              expiresAt:
              old.expiresAt,

              active:
              old.active,

              createdAt:
              old.createdAt,

              updatedAt:
              old.updatedAt,
            );
      });

    } catch (e) {

      debugPrint(
        "Failed to mark notification as read: $e",
      );
    }
  }

  // ==========================================================
  // FORMAT NOTIFICATION TYPE
  // ==========================================================

  String formatNotificationType(
      String type,
      ) {

    switch (type) {

      case "EMERGENCY_REQUEST":
        return "Emergency Blood Request";

      case "REQUEST_ACCEPTED":
        return "Request Accepted";

      case "REQUEST_REJECTED":
        return "Request Rejected";

      case "LOW_STOCK":
        return "Low Blood Stock";

      default:
        return type
            .replaceAll("_", " ")
            .toLowerCase()
            .split(" ")
            .map(
              (word) =>
          word.isEmpty
              ? word
              : "${word[0].toUpperCase()}${word.substring(1)}",
        )
            .join(" ");
    }
  }

  // ==========================================================
  // FORMAT DATE
  // ==========================================================

  String formatDate(String value) {

    try {

      final DateTime date =
      DateTime.parse(value).toLocal();

      final String hour =
      date.hour.toString().padLeft(2, "0");

      final String minute =
      date.minute.toString().padLeft(2, "0");

      return "${date.day.toString().padLeft(2, "0")}/"
          "${date.month.toString().padLeft(2, "0")}/"
          "${date.year} "
          "$hour:$minute";

    } catch (_) {

      return value;
    }
  }

  // ==========================================================
  // NOTIFICATION ICON
  // ==========================================================

  IconData getNotificationIcon(
      String type,
      ) {

    switch (type) {

      case "EMERGENCY_REQUEST":
        return Icons.bloodtype;

      case "REQUEST_ACCEPTED":
        return Icons.check_circle;

      case "REQUEST_REJECTED":
        return Icons.cancel;

      case "LOW_STOCK":
        return Icons.warning;

      default:
        return Icons.notifications;
    }
  }

  // ==========================================================
  // NOTIFICATION CARD
  // ==========================================================

  Widget buildNotificationCard(
      NotificationModel notification,
      ) {

    final bool unread =
    !notification.isRead;

    return Card(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),

      elevation: unread ? 3 : 1,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: InkWell(

        borderRadius: BorderRadius.circular(16),

        onTap: () async {

          await markNotificationAsRead(
            notification,
          );
        },

        child: Padding(

          padding: const EdgeInsets.all(16),

          child: Row(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // =================================================
              // ICON
              // =================================================

              Container(
                width: 50,
                height: 50,

                decoration: BoxDecoration(
                  color: unread
                      ? const Color(0xffFDECEA)
                      : Colors.grey.shade100,

                  shape: BoxShape.circle,
                ),

                child: Icon(
                  getNotificationIcon(
                    notification.notificationType,
                  ),

                  color: unread
                      ? const Color(0xffC62828)
                      : Colors.grey,

                  size: 27,
                ),
              ),

              const SizedBox(width: 14),

              // =================================================
              // CONTENT
              // =================================================

              Expanded(
                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Row(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Expanded(
                          child: Text(
                            notification.title,

                            style: TextStyle(
                              fontSize: 16,

                              fontWeight:
                              unread
                                  ? FontWeight.bold
                                  : FontWeight.w600,

                              color:
                              Colors.black87,
                            ),
                          ),
                        ),

                        if (unread)

                          Container(
                            width: 9,
                            height: 9,

                            margin:
                            const EdgeInsets.only(
                              top: 5,
                              left: 8,
                            ),

                            decoration:
                            const BoxDecoration(
                              color:
                              Color(0xffC62828),
                              shape:
                              BoxShape.circle,
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Text(
                      notification.message,

                      style: TextStyle(
                        fontSize: 14,

                        height: 1.4,

                        color:
                        Colors.grey.shade700,
                      ),
                    ),

                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey.shade500,
                        ),

                        const SizedBox(width: 4),

                        Expanded(
                          child: Text(
                            formatDate(
                              notification.sentAt,
                            ),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Flexible(
                          child: Text(
                            formatNotificationType(
                              notification.notificationType,
                            ),
                            textAlign: TextAlign.right,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffC62828),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // EMPTY STATE
  // ==========================================================

  Widget buildEmptyState() {

    return Center(

      child: Padding(

        padding:
        const EdgeInsets.all(30),

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              Icons.notifications_none,
              size: 80,
              color: Colors.grey.shade400,
            ),

            const SizedBox(height: 20),

            const Text(
              "No Notifications",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "You don't have any notifications yet.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // ERROR STATE
  // ==========================================================

  Widget buildErrorState() {

    return Center(

      child: Padding(

        padding:
        const EdgeInsets.all(30),

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              Icons.error_outline,
              size: 70,
              color: Colors.red.shade300,
            ),

            const SizedBox(height: 15),

            const Text(
              "Unable to load notifications",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              errorMessage ?? "Unknown error",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: loadNotifications,

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                const Color(0xffC62828),
              ),

              child: const Text(
                "Retry",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    final int unreadCount =
        notifications
            .where(
              (notification) =>
          !notification.isRead,
        )
            .length;

    return Scaffold(

      backgroundColor:
      const Color(0xffF7F7F7),

      appBar: AppBar(

        backgroundColor:
        const Color(0xffC62828),

        foregroundColor:
        Colors.white,

        elevation: 0,

        title: const Text(
          "Notifications",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [

          if (unreadCount > 0)

            Center(
              child: Padding(
                padding:
                const EdgeInsets.only(
                  right: 16,
                ),

                child: Text(
                  "$unreadCount unread",

                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
        ],
      ),

      body: RefreshIndicator(

        color:
        const Color(0xffC62828),

        onRefresh:
        loadNotifications,

        child: isLoading

            ? const Center(
          child:
          CircularProgressIndicator(
            color:
            Color(0xffC62828),
          ),
        )

            : errorMessage != null

            ? buildErrorState()

            : notifications.isEmpty

            ? buildEmptyState()

            : ListView.builder(

          padding:
          const EdgeInsets.all(16),

          itemCount:
          notifications.length,

          itemBuilder:
              (context, index) {

            return buildNotificationCard(
              notifications[index],
            );
          },
        ),
      ),
    );
  }
}