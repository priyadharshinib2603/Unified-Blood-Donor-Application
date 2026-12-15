class AdminBloodInventoryModel {
  // ==========================================================
  // PRIMARY INFORMATION
  // ==========================================================

  final int id;

  // ==========================================================
  // BLOOD INFORMATION
  // ==========================================================

  final String? bloodGroup;
  final String? bloodComponent;

  // ==========================================================
  // INVENTORY INFORMATION
  // ==========================================================

  final int? availableUnits;
  final int? reservedUnits;
  final int? expiredUnits;
  final int? minimumUnits;
  final int? maximumStorageCapacity;

  // ==========================================================
  // DATE INFORMATION
  // ==========================================================

  final String? collectionDate;
  final String? expiryDate;
  final String? lastRestocked;
  final int? daysUntilExpiry;
  final bool? nearExpiry;

  // ==========================================================
  // STATISTICS
  // ==========================================================

  final int? totalCollectedUnits;
  final int? totalIssuedUnits;
  final int? discardedUnits;

  // ==========================================================
  // EMERGENCY
  // ==========================================================

  final bool? emergencyAvailable;

  // ==========================================================
  // STOCK HEALTH
  // ==========================================================

  final bool? lowStock;
  final bool? criticalStock;

  // ==========================================================
  // AI
  // ==========================================================

  final double? demandPredictionScore;
  final double? inventoryHealthScore;

  // ==========================================================
  // STATUS
  // ==========================================================

  final String? inventoryStatus;
  final bool? active;

  // ==========================================================
  // AUDIT
  // ==========================================================

  final String? createdAt;
  final String? updatedAt;

  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  const AdminBloodInventoryModel({
    required this.id,
    this.bloodGroup,
    this.bloodComponent,
    this.availableUnits,
    this.reservedUnits,
    this.expiredUnits,
    this.minimumUnits,
    this.maximumStorageCapacity,
    this.collectionDate,
    this.expiryDate,
    this.lastRestocked,
    this.daysUntilExpiry,
    this.nearExpiry,
    this.totalCollectedUnits,
    this.totalIssuedUnits,
    this.discardedUnits,
    this.emergencyAvailable,
    this.lowStock,
    this.criticalStock,
    this.demandPredictionScore,
    this.inventoryHealthScore,
    this.inventoryStatus,
    this.active,
    this.createdAt,
    this.updatedAt,
  });

  // ==========================================================
  // JSON → MODEL
  // ==========================================================

  factory AdminBloodInventoryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AdminBloodInventoryModel(
      // ------------------------------------------------------
      // Primary
      // ------------------------------------------------------

      id: (json['id'] as num?)?.toInt() ?? 0,

      // ------------------------------------------------------
      // Blood
      // ------------------------------------------------------

      bloodGroup:
      json['bloodGroup'] as String?,

      bloodComponent:
      json['bloodComponent'] as String?,

      // ------------------------------------------------------
      // Inventory
      // ------------------------------------------------------

      availableUnits:
      (json['availableUnits'] as num?)?.toInt(),

      reservedUnits:
      (json['reservedUnits'] as num?)?.toInt(),

      expiredUnits:
      (json['expiredUnits'] as num?)?.toInt(),

      minimumUnits:
      (json['minimumUnits'] as num?)?.toInt(),

      maximumStorageCapacity:
      (json['maximumStorageCapacity'] as num?)?.toInt(),

      // ------------------------------------------------------
      // Dates
      // ------------------------------------------------------

      collectionDate:
      json['collectionDate'] as String?,

      expiryDate:
      json['expiryDate'] as String?,

      lastRestocked:
      json['lastRestocked'] as String?,

      daysUntilExpiry:
      (json['daysUntilExpiry'] as num?)?.toInt(),

      nearExpiry:
      json['nearExpiry'] as bool?,

      // ------------------------------------------------------
      // Statistics
      // ------------------------------------------------------

      totalCollectedUnits:
      (json['totalCollectedUnits'] as num?)?.toInt(),

      totalIssuedUnits:
      (json['totalIssuedUnits'] as num?)?.toInt(),

      discardedUnits:
      (json['discardedUnits'] as num?)?.toInt(),

      // ------------------------------------------------------
      // Emergency
      // ------------------------------------------------------

      emergencyAvailable:
      json['emergencyAvailable'] as bool?,

      // ------------------------------------------------------
      // Stock health
      // ------------------------------------------------------

      lowStock:
      json['lowStock'] as bool?,

      criticalStock:
      json['criticalStock'] as bool?,

      // ------------------------------------------------------
      // AI
      // ------------------------------------------------------

      demandPredictionScore:
      (json['demandPredictionScore'] as num?)?.toDouble(),

      inventoryHealthScore:
      (json['inventoryHealthScore'] as num?)?.toDouble(),

      // ------------------------------------------------------
      // Status
      // ------------------------------------------------------

      inventoryStatus:
      json['inventoryStatus'] as String?,

      active:
      json['active'] as bool?,

      // ------------------------------------------------------
      // Audit
      // ------------------------------------------------------

      createdAt:
      json['createdAt'] as String?,

      updatedAt:
      json['updatedAt'] as String?,
    );
  }
}