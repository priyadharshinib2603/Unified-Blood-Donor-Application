package com.smartblood.backend.repository.bloodbank;

import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.bloodbank.BloodInventory;
import com.smartblood.backend.enums.bloodbank.BloodComponent;
import com.smartblood.backend.enums.bloodbank.InventoryStatus;
import com.smartblood.backend.enums.donor.BloodGroup;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Repository
public interface BloodInventoryRepository
        extends JpaRepository<BloodInventory, Long> {


    // ==========================================================
    // FIND BY ID
    // ==========================================================

    Optional<BloodInventory> findByIdAndActive(
            Long id,
            Boolean active
    );


    // ==========================================================
    // BLOOD BANK
    // ==========================================================

    List<BloodInventory> findByBloodBankAndActive(
            BloodBank bloodBank,
            Boolean active
    );


    List<BloodInventory> findByBloodBank_IdAndActive(
            Long bloodBankId,
            Boolean active
    );


    // ==========================================================
    // BLOOD GROUP
    // ==========================================================

    List<BloodInventory> findByBloodGroupAndActive(
            BloodGroup bloodGroup,
            Boolean active
    );


    // ==========================================================
    // BLOOD COMPONENT
    // ==========================================================

    List<BloodInventory> findByBloodComponentAndActive(
            BloodComponent bloodComponent,
            Boolean active
    );


    // ==========================================================
    // BLOOD BANK + GROUP
    // ==========================================================

    Optional<BloodInventory>
    findByBloodBankAndBloodGroupAndActive(
            BloodBank bloodBank,
            BloodGroup bloodGroup,
            Boolean active
    );


    Optional<BloodInventory>
    findByBloodBank_IdAndBloodGroupAndActive(
            Long bloodBankId,
            BloodGroup bloodGroup,
            Boolean active
    );


    // ==========================================================
    // BLOOD BANK + GROUP + COMPONENT
    // ==========================================================

    Optional<BloodInventory>
    findByBloodBankAndBloodGroupAndBloodComponentAndActive(
            BloodBank bloodBank,
            BloodGroup bloodGroup,
            BloodComponent bloodComponent,
            Boolean active
    );


    Optional<BloodInventory>
    findByBloodBank_IdAndBloodGroupAndBloodComponentAndActive(
            Long bloodBankId,
            BloodGroup bloodGroup,
            BloodComponent bloodComponent,
            Boolean active
    );


    // ==========================================================
    // INVENTORY STATUS
    // ==========================================================

    List<BloodInventory>
    findByInventoryStatusAndActive(
            InventoryStatus inventoryStatus,
            Boolean active
    );


    // ==========================================================
    // STOCK FLAGS
    // ==========================================================

    List<BloodInventory>
    findByLowStockAndActive(
            Boolean lowStock,
            Boolean active
    );


    List<BloodInventory>
    findByCriticalStockAndActive(
            Boolean criticalStock,
            Boolean active
    );


    List<BloodInventory>
    findByNearExpiryAndActive(
            Boolean nearExpiry,
            Boolean active
    );


    List<BloodInventory>
    findByEmergencyAvailableAndActive(
            Boolean emergencyAvailable,
            Boolean active
    );


    // ==========================================================
    // EXPIRY
    // ==========================================================

    List<BloodInventory>
    findByExpiryDateBeforeAndActive(
            LocalDate date,
            Boolean active
    );


    List<BloodInventory>
    findByExpiryDateBetweenAndActive(
            LocalDate startDate,
            LocalDate endDate,
            Boolean active
    );


    // ==========================================================
    // BLOOD BANK + EXPIRY
    // ==========================================================

    List<BloodInventory>
    findByBloodBank_IdAndExpiryDateBeforeAndActive(
            Long bloodBankId,
            LocalDate date,
            Boolean active
    );


    List<BloodInventory>
    findByBloodBank_IdAndExpiryDateBetweenAndActive(
            Long bloodBankId,
            LocalDate startDate,
            LocalDate endDate,
            Boolean active
    );


    // ==========================================================
    // ACTIVE RECORDS
    // ==========================================================

    List<BloodInventory> findByActive(
            Boolean active
    );


    // ==========================================================
    // AVAILABLE STOCK
    // ==========================================================

    List<BloodInventory>
    findByAvailableUnitsGreaterThanAndActive(
            Integer units,
            Boolean active
    );


    List<BloodInventory>
    findByBloodGroupAndAvailableUnitsGreaterThanAndActive(
            BloodGroup bloodGroup,
            Integer units,
            Boolean active
    );


    List<BloodInventory>
    findByBloodGroupAndBloodComponentAndAvailableUnitsGreaterThanAndActive(
            BloodGroup bloodGroup,
            BloodComponent bloodComponent,
            Integer units,
            Boolean active
    );


    // ==========================================================
    // AVAILABLE STOCK BY BLOOD BANK
    // ==========================================================

    List<BloodInventory>
    findByBloodBank_IdAndAvailableUnitsGreaterThanAndActive(
            Long bloodBankId,
            Integer units,
            Boolean active
    );


    List<BloodInventory>
    findByBloodBank_IdAndBloodGroupAndAvailableUnitsGreaterThanAndActive(
            Long bloodBankId,
            BloodGroup bloodGroup,
            Integer units,
            Boolean active
    );


    List<BloodInventory>
    findByBloodBank_IdAndBloodGroupAndBloodComponentAndAvailableUnitsGreaterThanAndActive(
            Long bloodBankId,
            BloodGroup bloodGroup,
            BloodComponent bloodComponent,
            Integer units,
            Boolean active
    );


    // ==========================================================
    // DUPLICATE CHECK
    // ==========================================================

    boolean
    existsByBloodBankAndBloodGroupAndBloodComponentAndActive(
            BloodBank bloodBank,
            BloodGroup bloodGroup,
            BloodComponent bloodComponent,
            Boolean active
    );


    // ==========================================================
    // COUNT BY BLOOD BANK
    // ==========================================================

    long countByBloodBankAndActive(
            BloodBank bloodBank,
            Boolean active
    );


    long countByBloodBank_IdAndActive(
            Long bloodBankId,
            Boolean active
    );


    // ==========================================================
    // DASHBOARD COUNTS
    // ==========================================================

    long countByActive(
            Boolean active
    );


    long countByBloodGroupAndActive(
            BloodGroup bloodGroup,
            Boolean active
    );


    long countByBloodComponentAndActive(
            BloodComponent bloodComponent,
            Boolean active
    );


    long countByInventoryStatusAndActive(
            InventoryStatus inventoryStatus,
            Boolean active
    );


    long countByLowStockAndActive(
            Boolean lowStock,
            Boolean active
    );


    long countByCriticalStockAndActive(
            Boolean criticalStock,
            Boolean active
    );


    long countByNearExpiryAndActive(
            Boolean nearExpiry,
            Boolean active
    );


    long countByEmergencyAvailableAndActive(
            Boolean emergencyAvailable,
            Boolean active
    );


    // ==========================================================
    // TOTAL AVAILABLE UNITS
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.availableUnits), 0)
            FROM BloodInventory b
            WHERE b.active = true
            """)
    Integer getTotalAvailableUnits();


    // ==========================================================
    // TOTAL RESERVED UNITS
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.reservedUnits), 0)
            FROM BloodInventory b
            WHERE b.active = true
            """)
    Integer getTotalReservedUnits();


    // ==========================================================
    // TOTAL EXPIRED UNITS
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.expiredUnits), 0)
            FROM BloodInventory b
            WHERE b.active = true
            """)
    Integer getTotalExpiredUnits();


    // ==========================================================
    // TOTAL COLLECTED UNITS
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.totalCollectedUnits), 0)
            FROM BloodInventory b
            WHERE b.active = true
            """)
    Integer getTotalCollectedUnits();


    // ==========================================================
    // TOTAL ISSUED UNITS
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.totalIssuedUnits), 0)
            FROM BloodInventory b
            WHERE b.active = true
            """)
    Integer getTotalIssuedUnits();


    // ==========================================================
    // TOTAL DISCARDED UNITS
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.discardedUnits), 0)
            FROM BloodInventory b
            WHERE b.active = true
            """)
    Integer getTotalDiscardedUnits();


    // ==========================================================
    // AVAILABLE BY BLOOD GROUP
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.availableUnits), 0)
            FROM BloodInventory b
            WHERE b.bloodGroup = :bloodGroup
            AND b.active = true
            """)
    Integer getAvailableUnitsByBloodGroup(
            @Param("bloodGroup")
            BloodGroup bloodGroup
    );


    // ==========================================================
    // AVAILABLE BY COMPONENT
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.availableUnits), 0)
            FROM BloodInventory b
            WHERE b.bloodComponent = :bloodComponent
            AND b.active = true
            """)
    Integer getAvailableUnitsByBloodComponent(
            @Param("bloodComponent")
            BloodComponent bloodComponent
    );


    // ==========================================================
    // AVAILABLE BY BLOOD BANK
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.availableUnits), 0)
            FROM BloodInventory b
            WHERE b.bloodBank.id = :bloodBankId
            AND b.active = true
            """)
    Integer getAvailableUnitsByBloodBank(
            @Param("bloodBankId")
            Long bloodBankId
    );


    // ==========================================================
    // AVAILABLE BY BANK + GROUP
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.availableUnits), 0)
            FROM BloodInventory b
            WHERE b.bloodBank.id = :bloodBankId
            AND b.bloodGroup = :bloodGroup
            AND b.active = true
            """)
    Integer getAvailableUnitsByBloodBankAndBloodGroup(
            @Param("bloodBankId")
            Long bloodBankId,

            @Param("bloodGroup")
            BloodGroup bloodGroup
    );


    // ==========================================================
    // AVAILABLE BY BANK + GROUP + COMPONENT
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.availableUnits), 0)
            FROM BloodInventory b
            WHERE b.bloodBank.id = :bloodBankId
            AND b.bloodGroup = :bloodGroup
            AND b.bloodComponent = :bloodComponent
            AND b.active = true
            """)
    Integer getAvailableUnitsByBloodBankGroupAndComponent(
            @Param("bloodBankId")
            Long bloodBankId,

            @Param("bloodGroup")
            BloodGroup bloodGroup,

            @Param("bloodComponent")
            BloodComponent bloodComponent
    );


    // ==========================================================
    // RESERVED BY BLOOD BANK
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.reservedUnits), 0)
            FROM BloodInventory b
            WHERE b.bloodBank.id = :bloodBankId
            AND b.active = true
            """)
    Integer getReservedUnitsByBloodBank(
            @Param("bloodBankId")
            Long bloodBankId
    );


    // ==========================================================
    // RESERVED BY BLOOD BANK + GROUP
    // ==========================================================

    @Query("""
            SELECT COALESCE(SUM(b.reservedUnits), 0)
            FROM BloodInventory b
            WHERE b.bloodBank.id = :bloodBankId
            AND b.bloodGroup = :bloodGroup
            AND b.active = true
            """)
    Integer getReservedUnitsByBloodBankAndBloodGroup(
            @Param("bloodBankId")
            Long bloodBankId,

            @Param("bloodGroup")
            BloodGroup bloodGroup
    );


    // ==========================================================
    // LOW STOCK BY BLOOD BANK
    // ==========================================================

    List<BloodInventory>
    findByBloodBank_IdAndLowStockAndActive(
            Long bloodBankId,
            Boolean lowStock,
            Boolean active
    );


    // ==========================================================
    // CRITICAL STOCK BY BLOOD BANK
    // ==========================================================

    List<BloodInventory>
    findByBloodBank_IdAndCriticalStockAndActive(
            Long bloodBankId,
            Boolean criticalStock,
            Boolean active
    );


    // ==========================================================
    // NEAR EXPIRY BY BLOOD BANK
    // ==========================================================

    List<BloodInventory>
    findByBloodBank_IdAndNearExpiryAndActive(
            Long bloodBankId,
            Boolean nearExpiry,
            Boolean active
    );


    // ==========================================================
    // EMERGENCY BY BLOOD BANK
    // ==========================================================

    List<BloodInventory>
    findByBloodBank_IdAndEmergencyAvailableAndActive(
            Long bloodBankId,
            Boolean emergencyAvailable,
            Boolean active
    );


    // ==========================================================
    // BLOOD BANK + INVENTORY STATUS
    // ==========================================================

    List<BloodInventory>
    findByBloodBank_IdAndInventoryStatusAndActive(
            Long bloodBankId,
            InventoryStatus inventoryStatus,
            Boolean active
    );


    // ==========================================================
    // ACTIVE NON-EXPIRED STOCK
    // ==========================================================
    //
    // Useful for:
    // - Blood availability search
    // - Emergency blood search
    // - Hospital requests
    //
    // ==========================================================

    @Query("""
            SELECT b
            FROM BloodInventory b
            WHERE b.active = true
            AND b.availableUnits > 0
            AND b.expiryDate >= :today
            ORDER BY b.expiryDate ASC
            """)
    List<BloodInventory> findAvailableNonExpiredInventory(
            @Param("today")
            LocalDate today
    );


    // ==========================================================
    // AVAILABLE NON-EXPIRED BY BLOOD GROUP
    // ==========================================================

    @Query("""
            SELECT b
            FROM BloodInventory b
            WHERE b.bloodGroup = :bloodGroup
            AND b.active = true
            AND b.availableUnits > 0
            AND b.expiryDate >= :today
            ORDER BY b.expiryDate ASC
            """)
    List<BloodInventory> findAvailableNonExpiredByBloodGroup(
            @Param("bloodGroup")
            BloodGroup bloodGroup,

            @Param("today")
            LocalDate today
    );


    // ==========================================================
    // AVAILABLE NON-EXPIRED BY GROUP + COMPONENT
    // ==========================================================

    @Query("""
            SELECT b
            FROM BloodInventory b
            WHERE b.bloodGroup = :bloodGroup
            AND b.bloodComponent = :bloodComponent
            AND b.active = true
            AND b.availableUnits > 0
            AND b.expiryDate >= :today
            ORDER BY b.expiryDate ASC
            """)
    List<BloodInventory>
    findAvailableNonExpiredByBloodGroupAndComponent(
            @Param("bloodGroup")
            BloodGroup bloodGroup,

            @Param("bloodComponent")
            BloodComponent bloodComponent,

            @Param("today")
            LocalDate today
    );


    // ==========================================================
    // AVAILABLE NON-EXPIRED BY BLOOD BANK
    // ==========================================================

    @Query("""
            SELECT b
            FROM BloodInventory b
            WHERE b.bloodBank.id = :bloodBankId
            AND b.active = true
            AND b.availableUnits > 0
            AND b.expiryDate >= :today
            ORDER BY b.expiryDate ASC
            """)
    List<BloodInventory> findAvailableNonExpiredByBloodBank(
            @Param("bloodBankId")
            Long bloodBankId,

            @Param("today")
            LocalDate today
    );


    // ==========================================================
    // AVAILABLE NON-EXPIRED BY BANK + GROUP + COMPONENT
    // ==========================================================

    @Query("""
            SELECT b
            FROM BloodInventory b
            WHERE b.bloodBank.id = :bloodBankId
            AND b.bloodGroup = :bloodGroup
            AND b.bloodComponent = :bloodComponent
            AND b.active = true
            AND b.availableUnits > 0
            AND b.expiryDate >= :today
            ORDER BY b.expiryDate ASC
            """)
    Optional<BloodInventory>
    findAvailableNonExpiredByBloodBankGroupAndComponent(
            @Param("bloodBankId")
            Long bloodBankId,

            @Param("bloodGroup")
            BloodGroup bloodGroup,

            @Param("bloodComponent")
            BloodComponent bloodComponent,

            @Param("today")
            LocalDate today
    );


    // ==========================================================
    // EXPIRING SOON
    // ==========================================================
    //
    // Used by the notification system to identify
    // inventory that is approaching expiry.
    //
    // ==========================================================

    @Query("""
            SELECT b
            FROM BloodInventory b
            WHERE b.active = true
            AND b.expiryDate BETWEEN :startDate AND :endDate
            ORDER BY b.expiryDate ASC
            """)
    List<BloodInventory> findExpiringSoon(
            @Param("startDate")
            LocalDate startDate,

            @Param("endDate")
            LocalDate endDate
    );


    // ==========================================================
    // LOW OR CRITICAL STOCK
    // ==========================================================

    @Query("""
            SELECT b
            FROM BloodInventory b
            WHERE b.active = true
            AND (
                b.lowStock = true
                OR b.criticalStock = true
            )
            ORDER BY b.availableUnits ASC
            """)
    List<BloodInventory> findLowOrCriticalStock();


    // ==========================================================
    // CRITICAL STOCK
    // ==========================================================

    @Query("""
            SELECT b
            FROM BloodInventory b
            WHERE b.active = true
            AND b.criticalStock = true
            ORDER BY b.availableUnits ASC
            """)
    List<BloodInventory> findCriticalStock();


    // ==========================================================
    // EMERGENCY AVAILABLE INVENTORY
    // ==========================================================

    @Query("""
            SELECT b
            FROM BloodInventory b
            WHERE b.active = true
            AND b.emergencyAvailable = true
            AND b.availableUnits > 0
            AND b.expiryDate >= :today
            ORDER BY b.availableUnits DESC
            """)
    List<BloodInventory> findEmergencyAvailableInventory(
            @Param("today")
            LocalDate today
    );
}