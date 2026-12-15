class EmergencyRequestModel {
  // ==========================================================
  // PRIMARY KEY
  // ==========================================================

  final int id;

  // ==========================================================
  // PATIENT INFORMATION
  // ==========================================================

  final String patientName;
  final int patientAge;
  final String patientContactMobile;

  // ==========================================================
  // BLOOD REQUIREMENT
  // ==========================================================

  final String bloodGroup;
  final int unitsRequired;
  final String reason;

  // ==========================================================
  // HOSPITAL INFORMATION
  // ==========================================================

  final int hospitalId;
  final String hospitalName;

  // ==========================================================
  // REQUEST CONTACT INFORMATION
  // ==========================================================

  final String contactPersonName;
  final String contactPersonMobile;

  // ==========================================================
  // EMERGENCY INFORMATION
  // ==========================================================

  final String patientCondition;
  final String urgencyLevel;
  final String requiredDate;
  final String requiredBefore;

  // ==========================================================
  // REQUEST STATUS
  // ==========================================================

  final String status;

  // ==========================================================
  // AUDIT
  // ==========================================================

  final String createdAt;
  final String updatedAt;

  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  const EmergencyRequestModel({
    required this.id,

    required this.patientName,
    required this.patientAge,
    required this.patientContactMobile,

    required this.bloodGroup,
    required this.unitsRequired,
    required this.reason,

    required this.hospitalId,
    required this.hospitalName,

    required this.contactPersonName,
    required this.contactPersonMobile,

    required this.patientCondition,
    required this.urgencyLevel,
    required this.requiredDate,
    required this.requiredBefore,

    required this.status,

    required this.createdAt,
    required this.updatedAt,
  });

  // ==========================================================
  // JSON → MODEL
  // ==========================================================

  factory EmergencyRequestModel.fromJson(
      Map<String, dynamic> json) {

    return EmergencyRequestModel(

      id: _parseInt(json["id"]),

      // ------------------------------------------------------
      // PATIENT
      // ------------------------------------------------------

      patientName:
      json["patientName"]?.toString() ?? "",

      patientAge:
      _parseInt(json["patientAge"]),

      patientContactMobile:
      json["patientContactMobile"]?.toString() ?? "",

      // ------------------------------------------------------
      // BLOOD REQUIREMENT
      // ------------------------------------------------------

      bloodGroup:
      json["bloodGroup"]?.toString() ?? "",

      unitsRequired:
      _parseInt(json["unitsRequired"]),

      reason:
      json["reason"]?.toString() ?? "",

      // ------------------------------------------------------
      // HOSPITAL
      // ------------------------------------------------------

      hospitalId:
      _parseInt(json["hospitalId"]),

      hospitalName:
      json["hospitalName"]?.toString() ?? "",

      // ------------------------------------------------------
      // CONTACT
      // ------------------------------------------------------

      contactPersonName:
      json["contactPersonName"]?.toString() ?? "",

      contactPersonMobile:
      json["contactPersonMobile"]?.toString() ?? "",

      // ------------------------------------------------------
      // EMERGENCY
      // ------------------------------------------------------

      patientCondition:
      json["patientCondition"]?.toString() ?? "",

      urgencyLevel:
      json["urgencyLevel"]?.toString() ?? "",

      requiredDate:
      json["requiredDate"]?.toString() ?? "",

      requiredBefore:
      json["requiredBefore"]?.toString() ?? "",

      // ------------------------------------------------------
      // STATUS
      // ------------------------------------------------------

      status:
      json["status"]?.toString() ?? "",

      // ------------------------------------------------------
      // AUDIT
      // ------------------------------------------------------

      createdAt:
      json["createdAt"]?.toString() ?? "",

      updatedAt:
      json["updatedAt"]?.toString() ?? "",
    );
  }

  // ==========================================================
  // MODEL → JSON
  // ==========================================================

  Map<String, dynamic> toJson() {

    return {

      "id": id,

      // ------------------------------------------------------
      // PATIENT
      // ------------------------------------------------------

      "patientName": patientName,
      "patientAge": patientAge,
      "patientContactMobile":
      patientContactMobile,

      // ------------------------------------------------------
      // BLOOD REQUIREMENT
      // ------------------------------------------------------

      "bloodGroup": bloodGroup,
      "unitsRequired": unitsRequired,
      "reason": reason,

      // ------------------------------------------------------
      // HOSPITAL
      // ------------------------------------------------------

      "hospitalId": hospitalId,
      "hospitalName": hospitalName,

      // ------------------------------------------------------
      // CONTACT
      // ------------------------------------------------------

      "contactPersonName":
      contactPersonName,

      "contactPersonMobile":
      contactPersonMobile,

      // ------------------------------------------------------
      // EMERGENCY
      // ------------------------------------------------------

      "patientCondition":
      patientCondition,

      "urgencyLevel":
      urgencyLevel,

      "requiredDate":
      requiredDate,

      "requiredBefore":
      requiredBefore,

      // ------------------------------------------------------
      // STATUS
      // ------------------------------------------------------

      "status": status,

      // ------------------------------------------------------
      // AUDIT
      // ------------------------------------------------------

      "createdAt": createdAt,

      "updatedAt": updatedAt,
    };
  }

  // ==========================================================
  // INTEGER PARSER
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
}