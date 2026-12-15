class HospitalLocationModel {
  final int id;
  final String hospitalName;
  final String address;
  final String phoneNumber;
  final double latitude;
  final double longitude;
  final String hospitalType;

  const HospitalLocationModel({
    required this.id,
    required this.hospitalName,
    required this.address,
    required this.phoneNumber,
    required this.latitude,
    required this.longitude,
    required this.hospitalType,
  });

  factory HospitalLocationModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return HospitalLocationModel(
      id: _parseInt(json["id"]),
      hospitalName:
      json["hospitalName"]?.toString() ?? "",
      address:
      json["address"]?.toString() ?? "",
      phoneNumber:
      json["phoneNumber"]?.toString() ?? "",
      latitude:
      _parseDouble(json["latitude"]),
      longitude:
      _parseDouble(json["longitude"]),
      hospitalType:
      json["hospitalType"]?.toString() ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "hospitalName": hospitalName,
      "address": address,
      "phoneNumber": phoneNumber,
      "latitude": latitude,
      "longitude": longitude,
      "hospitalType": hospitalType,
    };
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;

    if (value is int) return value;

    if (value is double) {
      return value.toInt();
    }

    return int.tryParse(value.toString()) ?? 0;
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;

    if (value is double) return value;

    if (value is int) {
      return value.toDouble();
    }

    return double.tryParse(value.toString()) ?? 0.0;
  }
}