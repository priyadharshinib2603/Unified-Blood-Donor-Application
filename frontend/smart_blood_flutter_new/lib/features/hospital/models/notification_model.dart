class NotificationModel {

  // ==========================================================
  // PRIMARY INFORMATION
  // ==========================================================

  final int id;

  // ==========================================================
  // NOTIFICATION DETAILS
  // ==========================================================

  final String title;
  final String message;
  final String notificationType;
  final String priority;
  final String notificationChannel;

  // ==========================================================
  // RECIPIENT DETAILS
  // ==========================================================

  final String recipientType;
  final int recipientId;

  // ==========================================================
  // REFERENCE DETAILS
  // ==========================================================

  final int? referenceId;
  final String? referenceType;

  // ==========================================================
  // STATUS
  // ==========================================================

  final bool isRead;
  final String? readAt;
  final String sentAt;
  final String? expiresAt;
  final bool active;

  // ==========================================================
  // AUDIT
  // ==========================================================

  final String createdAt;
  final String updatedAt;

  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  const NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.notificationType,
    required this.priority,
    required this.notificationChannel,
    required this.recipientType,
    required this.recipientId,
    required this.referenceId,
    required this.referenceType,
    required this.isRead,
    required this.readAt,
    required this.sentAt,
    required this.expiresAt,
    required this.active,
    required this.createdAt,
    required this.updatedAt,
  });

  // ==========================================================
  // JSON → MODEL
  // ==========================================================

  factory NotificationModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return NotificationModel(

      id: _parseInt(json["id"]),

      title:
      json["title"]?.toString() ?? "",

      message:
      json["message"]?.toString() ?? "",

      notificationType:
      json["notificationType"]?.toString() ?? "",

      priority:
      json["priority"]?.toString() ?? "MEDIUM",

      notificationChannel:
      json["notificationChannel"]?.toString() ?? "IN_APP",

      recipientType:
      json["recipientType"]?.toString() ?? "",

      recipientId:
      _parseInt(json["recipientId"]),

      referenceId:
      json["referenceId"] == null
          ? null
          : _parseInt(json["referenceId"]),

      referenceType:
      json["referenceType"]?.toString(),

      isRead:
      _parseBool(json["isRead"]),

      readAt:
      json["readAt"]?.toString(),

      sentAt:
      json["sentAt"]?.toString() ?? "",

      expiresAt:
      json["expiresAt"]?.toString(),

      active:
      _parseBool(json["active"]),

      createdAt:
      json["createdAt"]?.toString() ?? "",

      updatedAt:
      json["updatedAt"]?.toString() ?? "",
    );
  }

  // ==========================================================
  // INTEGER
  // ==========================================================

  static int _parseInt(dynamic value) {

    if (value == null) {
      return 0;
    }

    if (value is int) {
      return value;
    }

    if (value is double) {
      return value.toInt();
    }

    return int.tryParse(
      value.toString(),
    ) ??
        0;
  }

  // ==========================================================
  // BOOLEAN
  // ==========================================================

  static bool _parseBool(dynamic value) {

    if (value == null) {
      return false;
    }

    if (value is bool) {
      return value;
    }

    if (value is int) {
      return value == 1;
    }

    if (value is String) {

      final String normalized =
      value.trim().toLowerCase();

      return normalized == "true" ||
          normalized == "1";
    }

    return false;
  }
}