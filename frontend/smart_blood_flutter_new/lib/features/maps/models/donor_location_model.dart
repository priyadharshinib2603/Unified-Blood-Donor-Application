class DonorLocationModel {
  // ==========================================
  // BASIC DONOR INFORMATION
  // ==========================================

  final int id;

  final String fullName;

  final String bloodGroup;

  final String city;

  final String phoneNumber;


  // ==========================================
  // LOCATION INFORMATION
  // ==========================================

  final double? latitude;

  final double? longitude;


  // ==========================================
  // DONOR STATUS
  // ==========================================

  final bool eligible;

  final bool available;

  final bool active;


  // ==========================================
  // DISTANCE
  // ==========================================
  //
  // Returned by:
  // /donors/nearest
  // /donors/radius
  // /donors/emergency
  //
  // Distance is in kilometers.
  //
  // ==========================================

  final double? distance;


  // ==========================================
  // CONSTRUCTOR
  // ==========================================

  DonorLocationModel({
    required this.id,
    required this.fullName,
    required this.bloodGroup,
    required this.city,
    required this.phoneNumber,

    required this.latitude,
    required this.longitude,

    required this.eligible,

    this.available = true,
    this.active = true,

    this.distance,
  });


  // ==========================================
  // FROM NORMAL DONOR JSON
  // ==========================================
  //
  // Used by:
  // GET /donors
  //
  // This response comes directly from
  // the Donor entity.
  //
  // ==========================================

  factory DonorLocationModel.fromJson(
      Map<String, dynamic> json) {

    return DonorLocationModel(

      id: json["id"] ?? 0,

      fullName:
      json["fullName"] ?? "",

      bloodGroup:
      json["bloodGroup"] ?? "",

      city:
      json["city"] ?? "",

      phoneNumber:
      json["phoneNumber"] ?? "",


      // ------------------------------------------
      // GPS Location
      // ------------------------------------------

      latitude: json["latitude"] == null
          ? null
          : (json["latitude"] as num).toDouble(),

      longitude: json["longitude"] == null
          ? null
          : (json["longitude"] as num).toDouble(),


      // ------------------------------------------
      // Donor Status
      // ------------------------------------------

      eligible:
      json["eligible"] ?? false,

      available:
      json["available"] ?? true,

      active:
      json["active"] ?? true,


      // Normal /donors response does not
      // necessarily contain distance.

      distance: json["distance"] == null
          ? null
          : (json["distance"] as num).toDouble(),
    );
  }


  // ==========================================
  // FROM DISTANCE DTO JSON
  // ==========================================
  //
  // Used by:
  //
  // GET /donors/nearest
  // GET /donors/radius
  // GET /donors/emergency
  //
  // Backend DTO:
  //
  // DonorDistanceDTO
  //
  // Fields returned by backend:
  //
  // id
  // fullName
  // bloodGroup
  // city
  // distance
  //
  // ==========================================

  factory DonorLocationModel.fromDistanceJson(
      Map<String, dynamic> json) {

    return DonorLocationModel(

      id: json["id"] ?? 0,

      fullName:
      json["fullName"] ?? "",

      bloodGroup:
      json["bloodGroup"] ?? "",

      city:
      json["city"] ?? "",

      phoneNumber:
      json["phoneNumber"] ?? "",


      // ------------------------------------------
      // Distance API currently does NOT return
      // latitude and longitude.
      // ------------------------------------------

      latitude: json["latitude"] == null
          ? null
          : (json["latitude"] as num).toDouble(),

      longitude: json["longitude"] == null
          ? null
          : (json["longitude"] as num).toDouble(),


      // ------------------------------------------
      // Status
      // ------------------------------------------

      eligible:
      json["eligible"] ?? true,

      available:
      json["available"] ?? true,

      active:
      json["active"] ?? true,


      // ------------------------------------------
      // Distance
      // ------------------------------------------

      distance: json["distance"] == null
          ? null
          : (json["distance"] as num).toDouble(),
    );
  }


  // ==========================================
  // TO JSON
  // ==========================================

  Map<String, dynamic> toJson() {

    return {

      "id": id,

      "fullName":
      fullName,

      "bloodGroup":
      bloodGroup,

      "city":
      city,

      "phoneNumber":
      phoneNumber,

      "latitude":
      latitude,

      "longitude":
      longitude,

      "eligible":
      eligible,

      "available":
      available,

      "active":
      active,

      "distance":
      distance,
    };
  }
}