class HospitalLocationModel {

  final int id;

  final String hospitalName;

  final String address;

  final String phoneNumber;

  final double? latitude;

  final double? longitude;

  final String hospitalType;

  final String? district;

  final String? city;

  final String? state;

  final String? pincode;

  final String? verificationStatus;

  final bool? active;


  HospitalLocationModel({
    required this.id,
    required this.hospitalName,
    required this.address,
    required this.phoneNumber,
    required this.latitude,
    required this.longitude,
    required this.hospitalType,
    this.district,
    this.city,
    this.state,
    this.pincode,
    this.verificationStatus,
    this.active,
  });


  // ==========================================
  // JSON → MODEL
  // ==========================================

  factory HospitalLocationModel.fromJson(
      Map<String, dynamic> json) {

    return HospitalLocationModel(

      id:
      (json["id"] as num?)?.toInt() ?? 0,

      hospitalName:
      json["hospitalName"]?.toString() ??
          "Unknown Hospital",

      address:
      json["address"]?.toString() ??
          "",

      phoneNumber:
      json["phoneNumber"]?.toString() ??
          "",

      latitude:
      (json["latitude"] as num?)?.toDouble(),

      longitude:
      (json["longitude"] as num?)?.toDouble(),

      // Backend sends enum as string,
      // for example GOVERNMENT / PRIVATE.

      hospitalType:
      json["hospitalType"]?.toString() ??
          "UNKNOWN",

      district:
      json["district"]?.toString(),

      city:
      json["city"]?.toString(),

      state:
      json["state"]?.toString(),

      pincode:
      json["pincode"]?.toString(),

      verificationStatus:
      json["verificationStatus"]?.toString(),

      active:
      json["active"] as bool?,
    );
  }
}