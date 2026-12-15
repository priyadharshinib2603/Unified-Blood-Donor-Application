package com.smartblood.backend.dto.bloodbank.inventory;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class InventoryStatisticsResponse {

    // ==========================================================
    // INVENTORY RECORDS
    // ==========================================================

    private long totalInventoryRecords;


    // ==========================================================
    // TOTAL UNITS
    // ==========================================================

    private int totalUnits;


    // ==========================================================
    // CURRENT STOCK
    // ==========================================================

    private int availableUnits;

    private int reservedUnits;


    // ==========================================================
    // EXPIRED STOCK
    // ==========================================================

    private int expiredUnits;


    // ==========================================================
    // INVENTORY MOVEMENT
    // ==========================================================

    private int totalCollectedUnits;

    private int totalIssuedUnits;

    private int totalDiscardedUnits;


    // ==========================================================
    // STOCK ALERT COUNTS
    // ==========================================================

    private long lowStockCount;

    private long criticalStockCount;

    private long expiringSoonCount;
}