class InventoryStatisticsModel {
  final int totalInventoryRecords;

  final int totalUnits;
  final int availableUnits;
  final int reservedUnits;
  final int expiredUnits;

  final int totalCollectedUnits;
  final int totalIssuedUnits;
  final int totalDiscardedUnits;

  final int lowStockCount;
  final int criticalStockCount;
  final int expiringSoonCount;

  const InventoryStatisticsModel({
    required this.totalInventoryRecords,
    required this.totalUnits,
    required this.availableUnits,
    required this.reservedUnits,
    required this.expiredUnits,
    required this.totalCollectedUnits,
    required this.totalIssuedUnits,
    required this.totalDiscardedUnits,
    required this.lowStockCount,
    required this.criticalStockCount,
    required this.expiringSoonCount,
  });

  // ==========================================================
  // FROM JSON
  // ==========================================================

  factory InventoryStatisticsModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return InventoryStatisticsModel(
      totalInventoryRecords:
      _toInt(json['totalInventoryRecords']),

      totalUnits:
      _toInt(json['totalUnits']),

      availableUnits:
      _toInt(json['availableUnits']),

      reservedUnits:
      _toInt(json['reservedUnits']),

      expiredUnits:
      _toInt(json['expiredUnits']),

      totalCollectedUnits:
      _toInt(json['totalCollectedUnits']),

      totalIssuedUnits:
      _toInt(json['totalIssuedUnits']),

      totalDiscardedUnits:
      _toInt(json['totalDiscardedUnits']),

      lowStockCount:
      _toInt(json['lowStockCount']),

      criticalStockCount:
      _toInt(json['criticalStockCount']),

      expiringSoonCount:
      _toInt(json['expiringSoonCount']),
    );
  }

  // ==========================================================
  // TO JSON
  // ==========================================================

  Map<String, dynamic> toJson() {
    return {
      'totalInventoryRecords': totalInventoryRecords,
      'totalUnits': totalUnits,
      'availableUnits': availableUnits,
      'reservedUnits': reservedUnits,
      'expiredUnits': expiredUnits,
      'totalCollectedUnits': totalCollectedUnits,
      'totalIssuedUnits': totalIssuedUnits,
      'totalDiscardedUnits': totalDiscardedUnits,
      'lowStockCount': lowStockCount,
      'criticalStockCount': criticalStockCount,
      'expiringSoonCount': expiringSoonCount,
    };
  }

  // ==========================================================
  // INTEGER CONVERSION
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
}