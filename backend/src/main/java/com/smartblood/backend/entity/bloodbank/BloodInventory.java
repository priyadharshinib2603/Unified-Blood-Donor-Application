package com.smartblood.backend.entity.bloodbank;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.smartblood.backend.enums.bloodbank.BloodComponent;
import com.smartblood.backend.enums.bloodbank.InventoryStatus;
import com.smartblood.backend.enums.donor.BloodGroup;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;

@Entity
@Table(
        name = "blood_inventory",
        uniqueConstraints = {
                @UniqueConstraint(
                        name = "uk_blood_bank_group_component_active",
                        columnNames = {
                                "blood_bank_id",
                                "blood_group",
                                "blood_component",
                                "active"
                        }
                )
        }
)
@Data
@NoArgsConstructor
@AllArgsConstructor
public class BloodInventory {

    // ==========================================================
    // PRIMARY KEY
    // ==========================================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    // ==========================================================
    // BLOOD INFORMATION
    // ==========================================================

    @NotNull(message = "Blood Group is required")
    @Enumerated(EnumType.STRING)
    @Column(
            name = "blood_group",
            nullable = false
    )
    private BloodGroup bloodGroup;


    @NotNull(message = "Blood Component is required")
    @Enumerated(EnumType.STRING)
    @Column(
            name = "blood_component",
            nullable = false
    )
    private BloodComponent bloodComponent;


    // ==========================================================
    // INVENTORY INFORMATION
    // ==========================================================

    @NotNull(message = "Available Units are required")
    @Min(
            value = 0,
            message = "Available units cannot be negative"
    )
    @Column(
            name = "available_units",
            nullable = false
    )
    private Integer availableUnits = 0;


    @NotNull(message = "Reserved units are required")
    @Min(
            value = 0,
            message = "Reserved units cannot be negative"
    )
    @Column(
            name = "reserved_units",
            nullable = false
    )
    private Integer reservedUnits = 0;


    @NotNull(message = "Expired units are required")
    @Min(
            value = 0,
            message = "Expired units cannot be negative"
    )
    @Column(
            name = "expired_units",
            nullable = false
    )
    private Integer expiredUnits = 0;


    @NotNull(message = "Minimum units are required")
    @Min(
            value = 0,
            message = "Minimum units cannot be negative"
    )
    @Column(
            name = "minimum_units",
            nullable = false
    )
    private Integer minimumUnits = 10;


    @NotNull(message = "Maximum storage capacity is required")
    @Min(
            value = 0,
            message = "Maximum storage capacity cannot be negative"
    )
    @Column(
            name = "maximum_storage_capacity",
            nullable = false
    )
    private Integer maximumStorageCapacity = 0;


    // ==========================================================
    // BLOOD DATES
    // ==========================================================

    @NotNull(message = "Collection Date is required")
    @Column(
            name = "collection_date",
            nullable = false
    )
    private LocalDate collectionDate;


    @NotNull(message = "Expiry Date is required")
    @Column(
            name = "expiry_date",
            nullable = false
    )
    private LocalDate expiryDate;


    @NotNull(message = "Last Restocked date is required")
    @Column(
            name = "last_restocked",
            nullable = false
    )
    private LocalDate lastRestocked = LocalDate.now();


    @NotNull
    @Column(
            name = "days_until_expiry",
            nullable = false
    )
    private Integer daysUntilExpiry = 0;


    @NotNull
    @Column(
            name = "near_expiry",
            nullable = false
    )
    private Boolean nearExpiry = false;


    // ==========================================================
    // BLOOD BANK RELATIONSHIP
    // ==========================================================

    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(
            name = "blood_bank_id",
            nullable = false
    )
    private BloodBank bloodBank;


    // ==========================================================
    // INVENTORY STATISTICS
    // ==========================================================

    @NotNull
    @Min(
            value = 0,
            message = "Total collected units cannot be negative"
    )
    @Column(
            name = "total_collected_units",
            nullable = false
    )
    private Integer totalCollectedUnits = 0;


    @NotNull
    @Min(
            value = 0,
            message = "Total issued units cannot be negative"
    )
    @Column(
            name = "total_issued_units",
            nullable = false
    )
    private Integer totalIssuedUnits = 0;


    @NotNull
    @Min(
            value = 0,
            message = "Discarded units cannot be negative"
    )
    @Column(
            name = "discarded_units",
            nullable = false
    )
    private Integer discardedUnits = 0;


    // ==========================================================
    // EMERGENCY AVAILABILITY
    // ==========================================================

    @NotNull
    @Column(
            name = "emergency_available",
            nullable = false
    )
    private Boolean emergencyAvailable = true;


    // ==========================================================
    // INVENTORY HEALTH
    // ==========================================================

    @NotNull
    @Column(
            name = "low_stock",
            nullable = false
    )
    private Boolean lowStock = false;


    @NotNull
    @Column(
            name = "critical_stock",
            nullable = false
    )
    private Boolean criticalStock = false;


    // ==========================================================
    // AI / PREDICTION INFORMATION
    // ==========================================================

    @NotNull
    @DecimalMin(
            value = "0.0",
            message = "Demand Prediction Score cannot be negative"
    )
    @DecimalMax(
            value = "100.0",
            message = "Demand Prediction Score cannot exceed 100"
    )
    @Column(
            name = "demand_prediction_score",
            nullable = false
    )
    private Double demandPredictionScore = 0.0;


    @NotNull
    @DecimalMin(
            value = "0.0",
            message = "Inventory Health Score cannot be negative"
    )
    @DecimalMax(
            value = "100.0",
            message = "Inventory Health Score cannot exceed 100"
    )
    @Column(
            name = "inventory_health_score",
            nullable = false
    )
    private Double inventoryHealthScore = 100.0;


    // ==========================================================
    // INVENTORY STATUS
    // ==========================================================

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(
            name = "inventory_status",
            nullable = false
    )
    private InventoryStatus inventoryStatus =
            InventoryStatus.AVAILABLE;


    // ==========================================================
    // SOFT DELETE
    // ==========================================================

    @NotNull
    @Column(
            name = "active",
            nullable = false
    )
    private Boolean active = true;


    // ==========================================================
    // AUDIT INFORMATION
    // ==========================================================

    @NotNull
    @Column(
            name = "created_at",
            nullable = false,
            updatable = false
    )
    private LocalDateTime createdAt;


    @NotNull
    @Column(
            name = "updated_at",
            nullable = false
    )
    private LocalDateTime updatedAt;


    // ==========================================================
    // CREATE
    // ==========================================================

    @PrePersist
    protected void onCreate() {

        LocalDateTime now = LocalDateTime.now();

        createdAt = now;
        updatedAt = now;

        initializeDefaults();

        validateEntityData();

        calculateInventoryStatus();
    }


    // ==========================================================
    // UPDATE
    // ==========================================================

    @PreUpdate
    protected void onUpdate() {

        updatedAt = LocalDateTime.now();

        initializeDefaults();

        validateEntityData();

        calculateInventoryStatus();
    }


    // ==========================================================
    // DEFAULT VALUES
    // ==========================================================

    private void initializeDefaults() {

        if (availableUnits == null) {
            availableUnits = 0;
        }

        if (reservedUnits == null) {
            reservedUnits = 0;
        }

        if (expiredUnits == null) {
            expiredUnits = 0;
        }

        if (minimumUnits == null) {
            minimumUnits = 10;
        }

        if (maximumStorageCapacity == null) {
            maximumStorageCapacity = 0;
        }

        if (lastRestocked == null) {
            lastRestocked = LocalDate.now();
        }

        if (daysUntilExpiry == null) {
            daysUntilExpiry = 0;
        }

        if (nearExpiry == null) {
            nearExpiry = false;
        }

        if (totalCollectedUnits == null) {
            totalCollectedUnits = 0;
        }

        if (totalIssuedUnits == null) {
            totalIssuedUnits = 0;
        }

        if (discardedUnits == null) {
            discardedUnits = 0;
        }

        if (emergencyAvailable == null) {
            emergencyAvailable = true;
        }

        if (lowStock == null) {
            lowStock = false;
        }

        if (criticalStock == null) {
            criticalStock = false;
        }

        if (demandPredictionScore == null) {
            demandPredictionScore = 0.0;
        }

        if (inventoryHealthScore == null) {
            inventoryHealthScore = 100.0;
        }

        if (inventoryStatus == null) {
            inventoryStatus = InventoryStatus.AVAILABLE;
        }

        if (active == null) {
            active = true;
        }
    }


    // ==========================================================
    // ENTITY VALIDATION
    // ==========================================================

    private void validateEntityData() {

        if (bloodGroup == null) {

            throw new IllegalStateException(
                    "Blood Group is required."
            );
        }

        if (bloodComponent == null) {

            throw new IllegalStateException(
                    "Blood Component is required."
            );
        }

        if (bloodBank == null) {

            throw new IllegalStateException(
                    "Blood Bank is required."
            );
        }

        if (availableUnits < 0) {

            throw new IllegalStateException(
                    "Available units cannot be negative."
            );
        }

        if (reservedUnits < 0) {

            throw new IllegalStateException(
                    "Reserved units cannot be negative."
            );
        }

        if (expiredUnits < 0) {

            throw new IllegalStateException(
                    "Expired units cannot be negative."
            );
        }

        if (minimumUnits < 0) {

            throw new IllegalStateException(
                    "Minimum units cannot be negative."
            );
        }

        if (maximumStorageCapacity < 0) {

            throw new IllegalStateException(
                    "Maximum storage capacity cannot be negative."
            );
        }

        if (totalCollectedUnits < 0) {

            throw new IllegalStateException(
                    "Total collected units cannot be negative."
            );
        }

        if (totalIssuedUnits < 0) {

            throw new IllegalStateException(
                    "Total issued units cannot be negative."
            );
        }

        if (discardedUnits < 0) {

            throw new IllegalStateException(
                    "Discarded units cannot be negative."
            );
        }

        if (demandPredictionScore < 0 ||
                demandPredictionScore > 100) {

            throw new IllegalStateException(
                    "Demand Prediction Score must be between 0 and 100."
            );
        }

        if (inventoryHealthScore < 0 ||
                inventoryHealthScore > 100) {

            throw new IllegalStateException(
                    "Inventory Health Score must be between 0 and 100."
            );
        }

        if (collectionDate == null) {

            throw new IllegalStateException(
                    "Collection Date is required."
            );
        }

        if (expiryDate == null) {

            throw new IllegalStateException(
                    "Expiry Date is required."
            );
        }

        if (expiryDate.isBefore(collectionDate)) {

            throw new IllegalStateException(
                    "Expiry Date cannot be before Collection Date."
            );
        }

        if (maximumStorageCapacity > 0 &&
                availableUnits > maximumStorageCapacity) {

            throw new IllegalStateException(
                    "Available units cannot exceed maximum storage capacity."
            );
        }

        /*
         * Reserved units are intentionally not compared
         * directly against available units.
         *
         * Example:
         *
         * Initial available units = 20
         *
         * Reserve 5 units
         *
         * Available units = 15
         * Reserved units = 5
         *
         * Therefore reservedUnits represents the
         * currently reserved quantity and should be
         * managed by the inventory service.
         */
    }


    // ==========================================================
    // CALCULATE INVENTORY STATUS
    // ==========================================================

    private void calculateInventoryStatus() {

        LocalDate today = LocalDate.now();


        // ------------------------------------------------------
        // EXPIRY INFORMATION
        // ------------------------------------------------------

        if (expiryDate != null) {

            daysUntilExpiry =
                    (int) ChronoUnit.DAYS.between(
                            today,
                            expiryDate
                    );

            nearExpiry =
                    daysUntilExpiry >= 0 &&
                            daysUntilExpiry <= 7;

        } else {

            daysUntilExpiry = 0;
            nearExpiry = false;
        }


        // ------------------------------------------------------
        // STOCK FLAGS
        // ------------------------------------------------------

        lowStock =
                availableUnits <= minimumUnits;

        criticalStock =
                availableUnits <= 5;


        // ------------------------------------------------------
        // INVENTORY STATUS
        // ------------------------------------------------------

        if (expiryDate != null &&
                expiryDate.isBefore(today)) {

            inventoryStatus =
                    InventoryStatus.EXPIRED;

        } else if (availableUnits <= 0) {

            inventoryStatus =
                    InventoryStatus.OUT_OF_STOCK;

        } else if (criticalStock) {

            inventoryStatus =
                    InventoryStatus.CRITICAL;

        } else if (lowStock) {

            inventoryStatus =
                    InventoryStatus.LOW_STOCK;

        } else {

            inventoryStatus =
                    InventoryStatus.AVAILABLE;
        }


        // ------------------------------------------------------
        // EMERGENCY AVAILABILITY
        // ------------------------------------------------------

        if (expiryDate != null &&
                expiryDate.isBefore(today)) {

            emergencyAvailable = false;

        } else if (availableUnits <= 0) {

            emergencyAvailable = false;

        } else {

            emergencyAvailable = true;
        }
    }
}