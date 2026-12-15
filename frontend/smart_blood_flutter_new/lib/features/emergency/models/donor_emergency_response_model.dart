class DonorEmergencyResponseModel {
  // ==========================================================
  // FIELDS
  // ==========================================================

  final int? id;

  final int donorId;

  final int bloodRequestId;

  final String responseStatus;

  final String? respondedAt;


  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  const DonorEmergencyResponseModel({
    this.id,
    required this.donorId,
    required this.bloodRequestId,
    required this.responseStatus,
    this.respondedAt,
  });


  // ==========================================================
  // FROM JSON
  // ==========================================================

  factory DonorEmergencyResponseModel.fromJson(
      Map<String, dynamic> json) {

    // --------------------------------------------------------
    // DONOR ID
    // --------------------------------------------------------

    int donorId = 0;

    final dynamic donor = json["donor"];

    if (donor is Map<String, dynamic>) {

      final dynamic value = donor["id"];

      if (value is int) {
        donorId = value;
      } else if (value is String) {
        donorId = int.tryParse(value) ?? 0;
      }

    } else if (json["donorId"] != null) {

      final dynamic value = json["donorId"];

      if (value is int) {
        donorId = value;
      } else if (value is String) {
        donorId = int.tryParse(value) ?? 0;
      }
    }


    // --------------------------------------------------------
    // BLOOD REQUEST ID
    // --------------------------------------------------------

    int bloodRequestId = 0;

    final dynamic bloodRequest =
    json["bloodRequest"];

    if (bloodRequest is Map<String, dynamic>) {

      final dynamic value =
      bloodRequest["id"];

      if (value is int) {
        bloodRequestId = value;
      } else if (value is String) {
        bloodRequestId =
            int.tryParse(value) ?? 0;
      }

    } else if (json["bloodRequestId"] != null) {

      final dynamic value =
      json["bloodRequestId"];

      if (value is int) {
        bloodRequestId = value;
      } else if (value is String) {
        bloodRequestId =
            int.tryParse(value) ?? 0;
      }
    }


    // --------------------------------------------------------
    // RESPONSE STATUS
    // --------------------------------------------------------

    final String responseStatus =
        json["responseStatus"]?.toString() ??
            "ACCEPTED";


    // --------------------------------------------------------
    // RESPONDED AT
    // --------------------------------------------------------

    final String? respondedAt =
    json["respondedAt"]?.toString();


    // --------------------------------------------------------
    // ID
    // --------------------------------------------------------

    int? responseId;

    final dynamic idValue = json["id"];

    if (idValue is int) {

      responseId = idValue;

    } else if (idValue is String) {

      responseId =
          int.tryParse(idValue);
    }


    // --------------------------------------------------------
    // RETURN MODEL
    // --------------------------------------------------------

    return DonorEmergencyResponseModel(
      id: responseId,
      donorId: donorId,
      bloodRequestId: bloodRequestId,
      responseStatus: responseStatus,
      respondedAt: respondedAt,
    );
  }


  // ==========================================================
  // TO JSON
  // ==========================================================

  Map<String, dynamic> toJson() {

    return {

      if (id != null)
        "id": id,

      "donor": {
        "id": donorId,
      },

      "bloodRequest": {
        "id": bloodRequestId,
      },

      "responseStatus":
      responseStatus,

      if (respondedAt != null)
        "respondedAt":
        respondedAt,
    };
  }


  // ==========================================================
  // COPY WITH
  // ==========================================================

  DonorEmergencyResponseModel copyWith({

    int? id,

    int? donorId,

    int? bloodRequestId,

    String? responseStatus,

    String? respondedAt,

  }) {

    return DonorEmergencyResponseModel(

      id: id ?? this.id,

      donorId:
      donorId ?? this.donorId,

      bloodRequestId:
      bloodRequestId ??
          this.bloodRequestId,

      responseStatus:
      responseStatus ??
          this.responseStatus,

      respondedAt:
      respondedAt ??
          this.respondedAt,
    );
  }
}