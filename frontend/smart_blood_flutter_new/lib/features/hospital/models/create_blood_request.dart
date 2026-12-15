class CreateBloodRequest {
  // ==========================================
  // Patient Information
  // ==========================================

  final String patientName;
  final int patientAge;
  final String patientContactMobile;

  // ==========================================
  // Blood Requirement
  // ==========================================

  final String bloodGroup;
  final int unitsRequired;
  final String reason;
  final String requiredDate;

  // ==========================================
  // Urgency Information
  // ==========================================

  final String patientCondition;
  final String urgencyLevel;
  final String? requiredBefore;

  // ==========================================
  // Contact Information
  // ==========================================

  final String contactPersonName;
  final String contactPersonMobile;

  // ==========================================
  // Constructor
  // ==========================================

  const CreateBloodRequest({
    required this.patientName,
    required this.patientAge,
    required this.patientContactMobile,

    required this.bloodGroup,
    required this.unitsRequired,
    required this.reason,
    required this.requiredDate,

    required this.patientCondition,
    required this.urgencyLevel,
    this.requiredBefore,

    required this.contactPersonName,
    required this.contactPersonMobile,
  });

  // ==========================================
  // JSON
  // ==========================================

  Map<String, dynamic> toJson() {
    return {
      // ==========================================
      // Patient Information
      // ==========================================

      "patientName": patientName,
      "patientAge": patientAge,
      "patientContactMobile": patientContactMobile,

      // ==========================================
      // Blood Requirement
      // ==========================================

      "bloodGroup": bloodGroup,
      "unitsRequired": unitsRequired,
      "reason": reason,
      "requiredDate": requiredDate,

      // ==========================================
      // Urgency Information
      // ==========================================

      "patientCondition": patientCondition,
      "urgencyLevel": urgencyLevel,
      "requiredBefore": requiredBefore,

      // ==========================================
      // Contact Information
      // ==========================================

      "contactPersonName": contactPersonName,
      "contactPersonMobile": contactPersonMobile,
    };
  }
}