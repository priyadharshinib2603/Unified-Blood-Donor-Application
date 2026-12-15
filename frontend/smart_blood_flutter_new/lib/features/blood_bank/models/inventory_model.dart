class InventoryModel {
  final int id;

  final String bloodGroup;
  final String bloodComponent;

  final int availableUnits;
  final int reservedUnits;
  final int expiredUnits;

  final int minimumUnits;
  final int maximumStorageCapacity;

  final String collectionDate;
  final String expiryDate;
  final String lastRestocked;

  final int daysUntilExpiry;
  final bool nearExpiry;

  final int totalCollectedUnits;
  final int totalIssuedUnits;
  final int discardedUnits;

  final bool emergencyAvailable;

  final bool lowStock;
  final bool criticalStock;

  final double demandPredictionScore;
  final double inventoryHealthScore;

  final String inventoryStatus;
  final bool active;

  final String createdAt;
  final String updatedAt;

  const InventoryModel({
    required this.id,
    required this.bloodGroup,
    required this.bloodComponent,
    required this.availableUnits,
    required this.reservedUnits,
    required this.expiredUnits,
    required this.minimumUnits,
    required this.maximumStorageCapacity,
    required this.collectionDate,
    required this.expiryDate,
    required this.lastRestocked,
    required this.daysUntilExpiry,
    required this.nearExpiry,
    required this.totalCollectedUnits,
    required this.totalIssuedUnits,
    required this.discardedUnits,
    required this.emergencyAvailable,
    required this.lowStock,
    required this.criticalStock,
    required this.demandPredictionScore,
    required this.inventoryHealthScore,
    required this.inventoryStatus,
    required this.active,
    required this.createdAt,
    required this.updatedAt,
  });

  // ==========================================================
  // FROM JSON
  // ==========================================================

  factory InventoryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return InventoryModel(
      id: _toInt(json['id']),

      bloodGroup:
      json['bloodGroup']?.toString() ?? '',

      bloodComponent:
      json['bloodComponent']?.toString() ?? '',

      availableUnits:
      _toInt(json['availableUnits']),

      reservedUnits:
      _toInt(json['reservedUnits']),

      expiredUnits:
      _toInt(json['expiredUnits']),

      minimumUnits:
      _toInt(json['minimumUnits']),

      maximumStorageCapacity:
      _toInt(json['maximumStorageCapacity']),

      collectionDate:
      json['collectionDate']?.toString() ?? '',

      expiryDate:
      json['expiryDate']?.toString() ?? '',

      lastRestocked:
      json['lastRestocked']?.toString() ?? '',

      daysUntilExpiry:
      _toInt(json['daysUntilExpiry']),

      nearExpiry:
      _toBool(json['nearExpiry']),

      totalCollectedUnits:
      _toInt(json['totalCollectedUnits']),

      totalIssuedUnits:
      _toInt(json['totalIssuedUnits']),

      discardedUnits:
      _toInt(json['discardedUnits']),

      emergencyAvailable:
      _toBool(json['emergencyAvailable']),

      lowStock:
      _toBool(json['lowStock']),

      criticalStock:
      _toBool(json['criticalStock']),

      demandPredictionScore:
      _toDouble(json['demandPredictionScore']),

      inventoryHealthScore:
      _toDouble(json['inventoryHealthScore']),

      inventoryStatus:
      json['inventoryStatus']?.toString() ?? '',

      active:
      _toBool(json['active']),

      createdAt:
      json['createdAt']?.toString() ?? '',

      updatedAt:
      json['updatedAt']?.toString() ?? '',
    );
  }

  // ==========================================================
  // TO JSON
  // ==========================================================

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bloodGroup': bloodGroup,
      'bloodComponent': bloodComponent,
      'availableUnits': availableUnits,
      'reservedUnits': reservedUnits,
      'expiredUnits': expiredUnits,
      'minimumUnits': minimumUnits,
      'maximumStorageCapacity': maximumStorageCapacity,
      'collectionDate': collectionDate,
      'expiryDate': expiryDate,
      'lastRestocked': lastRestocked,
      'daysUntilExpiry': daysUntilExpiry,
      'nearExpiry': nearExpiry,
      'totalCollectedUnits': totalCollectedUnits,
      'totalIssuedUnits': totalIssuedUnits,
      'discardedUnits': discardedUnits,
      'emergencyAvailable': emergencyAvailable,
      'lowStock': lowStock,
      'criticalStock': criticalStock,
      'demandPredictionScore': demandPredictionScore,
      'inventoryHealthScore': inventoryHealthScore,
      'inventoryStatus': inventoryStatus,
      'active': active,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  // ==========================================================
  // INTEGER
  // ==========================================================

  static int _toInt(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(
      value.toString(),
    ) ??
        0;
  }

  // ==========================================================
  // DOUBLE
  // ==========================================================

  static double _toDouble(dynamic value) {
    if (value == null) {
      return 0.0;
    }

    if (value is double) {
      return value;
    }

    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(
      value.toString(),
    ) ??
        0.0;
  }

  // ==========================================================
  // BOOLEAN
  // ==========================================================

  static bool _toBool(dynamic value) {
    if (value == null) {
      return false;
    }

    if (value is bool) {
      return value;
    }

    if (value is String) {
      return value.toLowerCase() == 'true';
    }

    if (value is num) {
      return value != 0;
    }

    return false;
  }
}