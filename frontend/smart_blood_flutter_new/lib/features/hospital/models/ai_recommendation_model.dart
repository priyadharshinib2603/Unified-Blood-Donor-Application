// ==========================================
// AI RECOMMENDATION MODEL
// ==========================================
//
// Represents the response received from:
//
// GET /api/hospitals/my-blood-requests/{id}/ai-recommendations
//
// The AI calculations are performed internally
// by the backend.
//
// The hospital only receives the donors
// recommended by the AI.
//
// ==========================================

class AIRecommendationModel {

  // ==========================================
  // RECOMMENDED DONORS
  // ==========================================

  final List<RecommendedDonorModel>
  recommendedDonors;


  // ==========================================
  // CONSTRUCTOR
  // ==========================================

  AIRecommendationModel({

    required this.recommendedDonors,

  });


  // ==========================================
  // FROM JSON
  // ==========================================

  factory AIRecommendationModel.fromJson(
      Map<String, dynamic> json) {

    return AIRecommendationModel(

      // ----------------------------------------
      // Recommended Donors
      // ----------------------------------------

      recommendedDonors:

      (json['recommendedDonors']
      as List<dynamic>?)
          ?.map(
            (item) =>
            RecommendedDonorModel.fromJson(
              item as Map<String, dynamic>,
            ),
      )
          .toList() ??
          [],
    );
  }


  // ==========================================
  // TO JSON
  // ==========================================

  Map<String, dynamic> toJson() {

    return {

      "recommendedDonors":
      recommendedDonors
          .map(
            (donor) => donor.toJson(),
      )
          .toList(),
    };
  }
}


// ==================================================
// RECOMMENDED DONOR MODEL
// ==================================================
//
// Represents a donor selected by the AI engine.
//
// Internal AI ranking scores are NOT exposed
// to the hospital.
//
// ==================================================

class RecommendedDonorModel {

  // ==========================================
  // DONOR ID
  // ==========================================

  final int donorId;


  // ==========================================
  // DONOR NAME
  // ==========================================

  final String donorName;


  // ==========================================
  // BLOOD GROUP
  // ==========================================

  final String bloodGroup;


  // ==========================================
  // CITY
  // ==========================================

  final String city;


  // ==========================================
  // RECOMMENDATION REASONS
  // ==========================================
  //
  // Simple reasons explaining why the donor
  // was selected by the AI.
  //
  // Example:
  //
  // Eligible for donation
  // Currently available
  // Nearby donor
  //
  // ==========================================

  final List<String>
  recommendationReasons;


  // ==========================================
  // CONSTRUCTOR
  // ==========================================

  RecommendedDonorModel({

    required this.donorId,

    required this.donorName,

    required this.bloodGroup,

    required this.city,

    required this.recommendationReasons,

  });


  // ==========================================
  // FROM JSON
  // ==========================================

  factory RecommendedDonorModel.fromJson(
      Map<String, dynamic> json) {

    return RecommendedDonorModel(

      // ----------------------------------------
      // Donor ID
      // ----------------------------------------

      donorId:
      (json['donorId'] as num?)
          ?.toInt() ??
          0,


      // ----------------------------------------
      // Donor Name
      // ----------------------------------------

      donorName:
      json['donorName']
          ?.toString() ??
          "Unknown Donor",


      // ----------------------------------------
      // Blood Group
      // ----------------------------------------

      bloodGroup:
      json['bloodGroup']
          ?.toString() ??
          "UNKNOWN",


      // ----------------------------------------
      // City
      // ----------------------------------------

      city:
      json['city']
          ?.toString() ??
          "Unknown",


      // ----------------------------------------
      // Recommendation Reasons
      // ----------------------------------------

      recommendationReasons:

      (json['recommendationReasons']
      as List<dynamic>?)
          ?.map(
            (item) => item.toString(),
      )
          .toList() ??
          [],
    );
  }


  // ==========================================
  // TO JSON
  // ==========================================

  Map<String, dynamic> toJson() {

    return {

      "donorId":
      donorId,

      "donorName":
      donorName,

      "bloodGroup":
      bloodGroup,

      "city":
      city,

      "recommendationReasons":
      recommendationReasons,
    };
  }
}