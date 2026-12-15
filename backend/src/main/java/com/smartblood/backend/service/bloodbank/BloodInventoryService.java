package com.smartblood.backend.service.bloodbank;

import com.smartblood.backend.dto.bloodbank.inventory.InventoryStatisticsResponse;
import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.bloodbank.BloodInventory;
import com.smartblood.backend.enums.bloodbank.BloodComponent;
import com.smartblood.backend.enums.bloodbank.InventoryStatus;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.exception.BadRequestException;
import com.smartblood.backend.exception.ResourceNotFoundException;
import com.smartblood.backend.repository.bloodbank.BloodBankRepository;
import com.smartblood.backend.repository.bloodbank.BloodInventoryRepository;

import jakarta.transaction.Transactional;

import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;

@Service
public class BloodInventoryService {

    // ==========================================================
    // DEPENDENCIES
    // ==========================================================

    private final BloodInventoryRepository bloodInventoryRepository;

    private final BloodBankRepository bloodBankRepository;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public BloodInventoryService(
            BloodInventoryRepository bloodInventoryRepository,
            BloodBankRepository bloodBankRepository) {

        this.bloodInventoryRepository = bloodInventoryRepository;
        this.bloodBankRepository = bloodBankRepository;
    }


    // ==========================================================
    // ADD INVENTORY
    // ==========================================================

    @Transactional
    public BloodInventory addInventory(
            Long bloodBankId,
            BloodInventory inventory) {

        validateId(bloodBankId);

        if (inventory == null) {

            throw new BadRequestException(
                    "Inventory data is required."
            );
        }

        if (inventory.getBloodGroup() == null) {

            throw new BadRequestException(
                    "Blood group is required."
            );
        }

        if (inventory.getBloodComponent() == null) {

            throw new BadRequestException(
                    "Blood component is required."
            );
        }

        if (inventory.getAvailableUnits() == null ||
                inventory.getAvailableUnits() < 0) {

            throw new BadRequestException(
                    "Available units cannot be negative."
            );
        }

        if (inventory.getCollectionDate() == null) {

            throw new BadRequestException(
                    "Collection date is required."
            );
        }

        if (inventory.getExpiryDate() == null) {

            throw new BadRequestException(
                    "Expiry date is required."
            );
        }

        if (inventory.getExpiryDate()
                .isBefore(inventory.getCollectionDate())) {

            throw new BadRequestException(
                    "Expiry date cannot be before collection date."
            );
        }

        BloodBank bloodBank =
                getActiveBloodBank(bloodBankId);

        inventory.setBloodBank(bloodBank);

        return bloodInventoryRepository.save(inventory);
    }


    // ==========================================================
    // GET ALL ACTIVE INVENTORY
    // ==========================================================

    public List<BloodInventory> getAllInventory() {

        return bloodInventoryRepository
                .findByActive(true);
    }


    // ==========================================================
    // GET INVENTORY BY ID
    // ==========================================================

    public BloodInventory getInventoryById(
            Long id) {

        validateId(id);

        return bloodInventoryRepository
                .findByIdAndActive(id, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Inventory not found with ID: " + id
                        )
                );
    }


    // ==========================================================
    // GET INVENTORY BY BLOOD BANK
    // ==========================================================

    public List<BloodInventory>
    getInventoryByBloodBank(
            Long bloodBankId) {

        getActiveBloodBank(bloodBankId);

        return bloodInventoryRepository
                .findByBloodBank_IdAndActive(
                        bloodBankId,
                        true
                );
    }


    // ==========================================================
    // GET INVENTORY BY BLOOD GROUP
    // ==========================================================

    public List<BloodInventory>
    getInventoryByBloodGroup(
            BloodGroup bloodGroup) {

        validateBloodGroup(bloodGroup);

        return bloodInventoryRepository
                .findByBloodGroupAndActive(
                        bloodGroup,
                        true
                );
    }


    // ==========================================================
    // GET INVENTORY BY COMPONENT
    // ==========================================================

    public List<BloodInventory>
    getInventoryByBloodComponent(
            BloodComponent bloodComponent) {

        validateBloodComponent(bloodComponent);

        return bloodInventoryRepository
                .findByBloodComponentAndActive(
                        bloodComponent,
                        true
                );
    }


    // ==========================================================
    // GET INVENTORY BY BLOOD BANK + GROUP + COMPONENT
    // ==========================================================

    public BloodInventory
    getInventoryByBloodGroupAndComponent(
            Long bloodBankId,
            BloodGroup bloodGroup,
            BloodComponent bloodComponent) {

        getActiveBloodBank(bloodBankId);

        validateBloodGroup(bloodGroup);

        validateBloodComponent(bloodComponent);

        return bloodInventoryRepository
                .findByBloodBank_IdAndBloodGroupAndBloodComponentAndActive(
                        bloodBankId,
                        bloodGroup,
                        bloodComponent,
                        true
                )
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Inventory not found for Blood Bank ID: "
                                        + bloodBankId
                                        + ", Blood Group: "
                                        + bloodGroup
                                        + ", Component: "
                                        + bloodComponent
                        )
                );
    }


    // ==========================================================
    // UPDATE INVENTORY
    // ==========================================================

    @Transactional
    public BloodInventory updateInventory(
            Long id,
            BloodInventory updatedInventory) {

        validateId(id);

        if (updatedInventory == null) {

            throw new BadRequestException(
                    "Inventory data is required."
            );
        }

        BloodInventory inventory =
                getInventoryById(id);


        // ------------------------------------------------------
        // BLOOD GROUP
        // ------------------------------------------------------

        if (updatedInventory.getBloodGroup() != null) {

            inventory.setBloodGroup(
                    updatedInventory.getBloodGroup()
            );
        }


        // ------------------------------------------------------
        // BLOOD COMPONENT
        // ------------------------------------------------------

        if (updatedInventory.getBloodComponent() != null) {

            inventory.setBloodComponent(
                    updatedInventory.getBloodComponent()
            );
        }


        // ------------------------------------------------------
        // AVAILABLE UNITS
        // ------------------------------------------------------

        if (updatedInventory.getAvailableUnits() != null) {

            validateNonNegative(
                    updatedInventory.getAvailableUnits(),
                    "Available units"
            );

            validateStorageCapacity(
                    inventory,
                    updatedInventory.getAvailableUnits()
            );

            inventory.setAvailableUnits(
                    updatedInventory.getAvailableUnits()
            );
        }


        // ------------------------------------------------------
        // RESERVED UNITS
        // ------------------------------------------------------

        if (updatedInventory.getReservedUnits() != null) {

            validateNonNegative(
                    updatedInventory.getReservedUnits(),
                    "Reserved units"
            );

            inventory.setReservedUnits(
                    updatedInventory.getReservedUnits()
            );
        }


        // ------------------------------------------------------
        // EXPIRED UNITS
        // ------------------------------------------------------

        if (updatedInventory.getExpiredUnits() != null) {

            validateNonNegative(
                    updatedInventory.getExpiredUnits(),
                    "Expired units"
            );

            inventory.setExpiredUnits(
                    updatedInventory.getExpiredUnits()
            );
        }


        // ------------------------------------------------------
        // MINIMUM UNITS
        // ------------------------------------------------------

        if (updatedInventory.getMinimumUnits() != null) {

            validateNonNegative(
                    updatedInventory.getMinimumUnits(),
                    "Minimum units"
            );

            inventory.setMinimumUnits(
                    updatedInventory.getMinimumUnits()
            );
        }


        // ------------------------------------------------------
        // MAXIMUM STORAGE CAPACITY
        // ------------------------------------------------------

        if (updatedInventory.getMaximumStorageCapacity() != null) {

            validateNonNegative(
                    updatedInventory.getMaximumStorageCapacity(),
                    "Maximum storage capacity"
            );

            inventory.setMaximumStorageCapacity(
                    updatedInventory
                            .getMaximumStorageCapacity()
            );

            validateStorageCapacity(
                    inventory,
                    inventory.getAvailableUnits()
            );
        }


        // ------------------------------------------------------
        // COLLECTION DATE
        // ------------------------------------------------------

        if (updatedInventory.getCollectionDate() != null) {

            inventory.setCollectionDate(
                    updatedInventory.getCollectionDate()
            );
        }


        // ------------------------------------------------------
        // EXPIRY DATE
        // ------------------------------------------------------

        if (updatedInventory.getExpiryDate() != null) {

            inventory.setExpiryDate(
                    updatedInventory.getExpiryDate()
            );
        }


        // ------------------------------------------------------
        // DATE VALIDATION
        // ------------------------------------------------------

        if (inventory.getCollectionDate() != null &&
                inventory.getExpiryDate() != null &&
                inventory.getExpiryDate()
                        .isBefore(
                                inventory.getCollectionDate()
                        )) {

            throw new BadRequestException(
                    "Expiry date cannot be before collection date."
            );
        }


        // ------------------------------------------------------
        // LAST RESTOCKED
        // ------------------------------------------------------

        if (updatedInventory.getLastRestocked() != null) {

            inventory.setLastRestocked(
                    updatedInventory.getLastRestocked()
            );
        }


        // ------------------------------------------------------
        // EMERGENCY AVAILABILITY
        // ------------------------------------------------------

        if (updatedInventory.getEmergencyAvailable() != null) {

            inventory.setEmergencyAvailable(
                    updatedInventory.getEmergencyAvailable()
            );
        }


        // ------------------------------------------------------
        // TOTAL COLLECTED
        // ------------------------------------------------------

        if (updatedInventory.getTotalCollectedUnits() != null) {

            validateNonNegative(
                    updatedInventory.getTotalCollectedUnits(),
                    "Total collected units"
            );

            inventory.setTotalCollectedUnits(
                    updatedInventory.getTotalCollectedUnits()
            );
        }


        // ------------------------------------------------------
        // TOTAL ISSUED
        // ------------------------------------------------------

        if (updatedInventory.getTotalIssuedUnits() != null) {

            validateNonNegative(
                    updatedInventory.getTotalIssuedUnits(),
                    "Total issued units"
            );

            inventory.setTotalIssuedUnits(
                    updatedInventory.getTotalIssuedUnits()
            );
        }


        // ------------------------------------------------------
        // DISCARDED UNITS
        // ------------------------------------------------------

        if (updatedInventory.getDiscardedUnits() != null) {

            validateNonNegative(
                    updatedInventory.getDiscardedUnits(),
                    "Discarded units"
            );

            inventory.setDiscardedUnits(
                    updatedInventory.getDiscardedUnits()
            );
        }


        // ------------------------------------------------------
        // AI DEMAND SCORE
        // ------------------------------------------------------

        if (updatedInventory.getDemandPredictionScore() != null) {

            validateScore(
                    updatedInventory.getDemandPredictionScore(),
                    "Demand prediction score"
            );

            inventory.setDemandPredictionScore(
                    updatedInventory.getDemandPredictionScore()
            );
        }


        // ------------------------------------------------------
        // INVENTORY HEALTH SCORE
        // ------------------------------------------------------

        if (updatedInventory.getInventoryHealthScore() != null) {

            validateScore(
                    updatedInventory.getInventoryHealthScore(),
                    "Inventory health score"
            );

            inventory.setInventoryHealthScore(
                    updatedInventory.getInventoryHealthScore()
            );
        }


        return bloodInventoryRepository.save(inventory);
    }


    // ==========================================================
    // SOFT DELETE INVENTORY
    // ==========================================================

    @Transactional
    public void deleteInventory(Long id) {

        BloodInventory inventory =
                getInventoryById(id);

        inventory.setActive(false);

        bloodInventoryRepository.save(inventory);
    }


    // ==========================================================
    // ADD BLOOD UNITS
    // ==========================================================

    @Transactional
    public BloodInventory addUnits(
            Long id,
            Integer units) {

        validateUnits(units);

        BloodInventory inventory =
                getInventoryById(id);

        int newAvailable =
                safeInt(inventory.getAvailableUnits())
                        + units;

        validateStorageCapacity(
                inventory,
                newAvailable
        );

        inventory.setAvailableUnits(
                newAvailable
        );

        inventory.setTotalCollectedUnits(
                safeInt(
                        inventory.getTotalCollectedUnits()
                ) + units
        );

        inventory.setLastRestocked(
                LocalDate.now()
        );

        return bloodInventoryRepository.save(
                inventory
        );
    }


    // ==========================================================
    // REDUCE / ISSUE BLOOD UNITS
    // ==========================================================

    @Transactional
    public BloodInventory reduceUnits(
            Long id,
            Integer units) {

        validateUnits(units);

        BloodInventory inventory =
                getInventoryById(id);

        int available =
                safeInt(
                        inventory.getAvailableUnits()
                );

        if (available < units) {

            throw new BadRequestException(
                    "Insufficient blood units available."
            );
        }

        inventory.setAvailableUnits(
                available - units
        );

        inventory.setTotalIssuedUnits(
                safeInt(
                        inventory.getTotalIssuedUnits()
                ) + units
        );

        return bloodInventoryRepository.save(
                inventory
        );
    }


    // ==========================================================
    // RESERVE BLOOD UNITS
    // ==========================================================
    //
    // AVAILABLE
    //     ↓
    // RESERVED
    //
    // This method is intentionally kept separate
    // from reduceUnits().
    //
    // ==========================================================

    @Transactional
    public BloodInventory reserveUnits(
            Long id,
            Integer units) {

        validateUnits(units);

        BloodInventory inventory =
                getInventoryById(id);

        int available =
                safeInt(
                        inventory.getAvailableUnits()
                );

        if (available < units) {

            throw new BadRequestException(
                    "Insufficient available blood units."
            );
        }

        inventory.setAvailableUnits(
                available - units
        );

        inventory.setReservedUnits(
                safeInt(
                        inventory.getReservedUnits()
                ) + units
        );

        return bloodInventoryRepository.save(
                inventory
        );
    }


    // ==========================================================
    // RELEASE RESERVED BLOOD UNITS
    // ==========================================================
    //
    // RESERVED
    //     ↓
    // AVAILABLE
    //
    // ==========================================================

    @Transactional
    public BloodInventory releaseReservedUnits(
            Long id,
            Integer units) {

        validateUnits(units);

        BloodInventory inventory =
                getInventoryById(id);

        int reserved =
                safeInt(
                        inventory.getReservedUnits()
                );

        if (reserved < units) {

            throw new BadRequestException(
                    "Insufficient reserved units."
            );
        }

        inventory.setReservedUnits(
                reserved - units
        );

        inventory.setAvailableUnits(
                safeInt(
                        inventory.getAvailableUnits()
                ) + units
        );

        return bloodInventoryRepository.save(
                inventory
        );
    }


    // ==========================================================
    // ISSUE RESERVED BLOOD UNITS
    // ==========================================================
    //
    // RESERVED
    //     ↓
    // ISSUED
    //
    // ==========================================================

    @Transactional
    public BloodInventory issueReservedUnits(
            Long id,
            Integer units) {

        validateUnits(units);

        BloodInventory inventory =
                getInventoryById(id);

        int reserved =
                safeInt(
                        inventory.getReservedUnits()
                );

        if (reserved < units) {

            throw new BadRequestException(
                    "Insufficient reserved units."
            );
        }

        inventory.setReservedUnits(
                reserved - units
        );

        inventory.setTotalIssuedUnits(
                safeInt(
                        inventory.getTotalIssuedUnits()
                ) + units
        );

        return bloodInventoryRepository.save(
                inventory
        );
    }


    // ==========================================================
    // MARK UNITS AS EXPIRED
    // ==========================================================

    @Transactional
    public BloodInventory markExpiredUnits(
            Long id,
            Integer units) {

        validateUnits(units);

        BloodInventory inventory =
                getInventoryById(id);

        int available =
                safeInt(
                        inventory.getAvailableUnits()
                );

        if (available < units) {

            throw new BadRequestException(
                    "Insufficient available units to mark as expired."
            );
        }

        inventory.setAvailableUnits(
                available - units
        );

        inventory.setExpiredUnits(
                safeInt(
                        inventory.getExpiredUnits()
                ) + units
        );

        inventory.setEmergencyAvailable(false);

        return bloodInventoryRepository.save(
                inventory
        );
    }


    // ==========================================================
    // DISCARD BLOOD UNITS
    // ==========================================================

    @Transactional
    public BloodInventory discardUnits(
            Long id,
            Integer units) {

        validateUnits(units);

        BloodInventory inventory =
                getInventoryById(id);

        int available =
                safeInt(
                        inventory.getAvailableUnits()
                );

        if (available < units) {

            throw new BadRequestException(
                    "Insufficient available units."
            );
        }

        inventory.setAvailableUnits(
                available - units
        );

        inventory.setDiscardedUnits(
                safeInt(
                        inventory.getDiscardedUnits()
                ) + units
        );

        return bloodInventoryRepository.save(
                inventory
        );
    }


    // ==========================================================
    // GET INVENTORY BY STATUS
    // ==========================================================

    public List<BloodInventory>
    getInventoryByStatus(
            InventoryStatus inventoryStatus) {

        if (inventoryStatus == null) {

            throw new BadRequestException(
                    "Inventory status is required."
            );
        }

        return bloodInventoryRepository
                .findByInventoryStatusAndActive(
                        inventoryStatus,
                        true
                );
    }


    // ==========================================================
    // LOW STOCK INVENTORY
    // ==========================================================

    public List<BloodInventory>
    getLowStockInventory() {

        return bloodInventoryRepository
                .findByLowStockAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // CRITICAL STOCK INVENTORY
    // ==========================================================

    public List<BloodInventory>
    getCriticalStockInventory() {

        return bloodInventoryRepository
                .findByCriticalStockAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // NEAR EXPIRY INVENTORY
    // ==========================================================

    public List<BloodInventory>
    getNearExpiryInventory() {

        return bloodInventoryRepository
                .findByNearExpiryAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // EMERGENCY AVAILABLE INVENTORY
    // ==========================================================

    public List<BloodInventory>
    getEmergencyAvailableInventory() {

        return bloodInventoryRepository
                .findByEmergencyAvailableAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // EXPIRED INVENTORY
    // ==========================================================

    public List<BloodInventory>
    getExpiredInventory() {

        return bloodInventoryRepository
                .findByExpiryDateBeforeAndActive(
                        LocalDate.now(),
                        true
                );
    }


    // ==========================================================
    // EXPIRING SOON INVENTORY
    // ==========================================================

    public List<BloodInventory>
    getExpiringSoonInventory() {

        return bloodInventoryRepository
                .findByExpiryDateBetweenAndActive(
                        LocalDate.now(),
                        LocalDate.now().plusDays(7),
                        true
                );
    }


    // ==========================================================
    // AVAILABLE INVENTORY
    // ==========================================================

    public List<BloodInventory>
    getAvailableInventory() {

        return bloodInventoryRepository
                .findByAvailableUnitsGreaterThanAndActive(
                        0,
                        true
                );
    }


    // ==========================================================
    // AVAILABLE BY BLOOD GROUP
    // ==========================================================

    public List<BloodInventory>
    getAvailableInventoryByBloodGroup(
            BloodGroup bloodGroup) {

        validateBloodGroup(bloodGroup);

        return bloodInventoryRepository
                .findByBloodGroupAndAvailableUnitsGreaterThanAndActive(
                        bloodGroup,
                        0,
                        true
                );
    }


    // ==========================================================
    // AVAILABLE BY GROUP + COMPONENT
    // ==========================================================

    public List<BloodInventory>
    getAvailableInventoryByBloodGroupAndComponent(
            BloodGroup bloodGroup,
            BloodComponent bloodComponent) {

        validateBloodGroup(bloodGroup);

        validateBloodComponent(bloodComponent);

        return bloodInventoryRepository
                .findByBloodGroupAndBloodComponentAndAvailableUnitsGreaterThanAndActive(
                        bloodGroup,
                        bloodComponent,
                        0,
                        true
                );
    }


    // ==========================================================
    // BLOOD BANK INVENTORY
    // ==========================================================

    public List<BloodInventory>
    getBloodBankInventory(
            Long bloodBankId) {

        return getInventoryByBloodBank(
                bloodBankId
        );
    }


    // ==========================================================
    // LOW STOCK BY BLOOD BANK
    // ==========================================================

    public List<BloodInventory>
    getLowStockByBloodBank(
            Long bloodBankId) {

        getActiveBloodBank(bloodBankId);

        return bloodInventoryRepository
                .findByBloodBank_IdAndLowStockAndActive(
                        bloodBankId,
                        true,
                        true
                );
    }


    // ==========================================================
    // CRITICAL STOCK BY BLOOD BANK
    // ==========================================================

    public List<BloodInventory>
    getCriticalStockByBloodBank(
            Long bloodBankId) {

        getActiveBloodBank(bloodBankId);

        return bloodInventoryRepository
                .findByBloodBank_IdAndCriticalStockAndActive(
                        bloodBankId,
                        true,
                        true
                );
    }


    // ==========================================================
    // EXPIRING BY BLOOD BANK
    // ==========================================================

    public List<BloodInventory>
    getExpiringInventoryByBloodBank(
            Long bloodBankId) {

        getActiveBloodBank(bloodBankId);

        return bloodInventoryRepository
                .findByBloodBank_IdAndExpiryDateBetweenAndActive(
                        bloodBankId,
                        LocalDate.now(),
                        LocalDate.now().plusDays(7),
                        true
                );
    }


    // ==========================================================
    // EXPIRED BY BLOOD BANK
    // ==========================================================

    public List<BloodInventory>
    getExpiredInventoryByBloodBank(
            Long bloodBankId) {

        getActiveBloodBank(bloodBankId);

        return bloodInventoryRepository
                .findByBloodBank_IdAndExpiryDateBeforeAndActive(
                        bloodBankId,
                        LocalDate.now(),
                        true
                );
    }


    // ==========================================================
    // EMERGENCY BY BLOOD BANK
    // ==========================================================

    public List<BloodInventory>
    getEmergencyInventoryByBloodBank(
            Long bloodBankId) {

        getActiveBloodBank(bloodBankId);

        return bloodInventoryRepository
                .findByBloodBank_IdAndEmergencyAvailableAndActive(
                        bloodBankId,
                        true,
                        true
                );
    }


    // ==========================================================
    // INVENTORY STATISTICS
    // ==========================================================

    public InventoryStatisticsResponse
    getInventoryStatistics(
            Long bloodBankId) {

        getActiveBloodBank(bloodBankId);

        List<BloodInventory> inventoryList =
                bloodInventoryRepository
                        .findByBloodBank_IdAndActive(
                                bloodBankId,
                                true
                        );

        int availableUnits =
                inventoryList.stream()
                        .mapToInt(i ->
                                safeInt(
                                        i.getAvailableUnits()
                                )
                        )
                        .sum();

        int reservedUnits =
                inventoryList.stream()
                        .mapToInt(i ->
                                safeInt(
                                        i.getReservedUnits()
                                )
                        )
                        .sum();

        int expiredUnits =
                inventoryList.stream()
                        .mapToInt(i ->
                                safeInt(
                                        i.getExpiredUnits()
                                )
                        )
                        .sum();

        int totalCollectedUnits =
                inventoryList.stream()
                        .mapToInt(i ->
                                safeInt(
                                        i.getTotalCollectedUnits()
                                )
                        )
                        .sum();

        int totalIssuedUnits =
                inventoryList.stream()
                        .mapToInt(i ->
                                safeInt(
                                        i.getTotalIssuedUnits()
                                )
                        )
                        .sum();

        int totalDiscardedUnits =
                inventoryList.stream()
                        .mapToInt(i ->
                                safeInt(
                                        i.getDiscardedUnits()
                                )
                        )
                        .sum();

        long lowStockCount =
                inventoryList.stream()
                        .filter(i ->
                                Boolean.TRUE.equals(
                                        i.getLowStock()
                                )
                        )
                        .count();

        long criticalStockCount =
                inventoryList.stream()
                        .filter(i ->
                                Boolean.TRUE.equals(
                                        i.getCriticalStock()
                                )
                        )
                        .count();

        long expiringSoonCount =
                inventoryList.stream()
                        .filter(i ->
                                Boolean.TRUE.equals(
                                        i.getNearExpiry()
                                )
                        )
                        .count();

        int totalUnits =
                availableUnits + reservedUnits;

        return new InventoryStatisticsResponse(
                inventoryList.size(),
                totalUnits,
                availableUnits,
                reservedUnits,
                expiredUnits,
                totalCollectedUnits,
                totalIssuedUnits,
                totalDiscardedUnits,
                lowStockCount,
                criticalStockCount,
                expiringSoonCount
        );
    }


    // ==========================================================
    // TOTAL INVENTORY RECORDS
    // ==========================================================

    public long getTotalInventoryRecords() {

        return bloodInventoryRepository
                .countByActive(true);
    }


    // ==========================================================
    // BLOOD GROUP COUNT
    // ==========================================================

    public long getBloodGroupCount(
            BloodGroup bloodGroup) {

        validateBloodGroup(bloodGroup);

        return bloodInventoryRepository
                .countByBloodGroupAndActive(
                        bloodGroup,
                        true
                );
    }


    // ==========================================================
    // COMPONENT COUNT
    // ==========================================================

    public long getBloodComponentCount(
            BloodComponent bloodComponent) {

        validateBloodComponent(bloodComponent);

        return bloodInventoryRepository
                .countByBloodComponentAndActive(
                        bloodComponent,
                        true
                );
    }


    // ==========================================================
    // INVENTORY STATUS COUNT
    // ==========================================================

    public long getInventoryStatusCount(
            InventoryStatus inventoryStatus) {

        if (inventoryStatus == null) {

            throw new BadRequestException(
                    "Inventory status is required."
            );
        }

        return bloodInventoryRepository
                .countByInventoryStatusAndActive(
                        inventoryStatus,
                        true
                );
    }


    // ==========================================================
    // LOW STOCK COUNT
    // ==========================================================

    public long getLowStockCount() {

        return bloodInventoryRepository
                .countByLowStockAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // CRITICAL STOCK COUNT
    // ==========================================================

    public long getCriticalStockCount() {

        return bloodInventoryRepository
                .countByCriticalStockAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // NEAR EXPIRY COUNT
    // ==========================================================

    public long getNearExpiryCount() {

        return bloodInventoryRepository
                .countByNearExpiryAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // EMERGENCY AVAILABLE COUNT
    // ==========================================================

    public long getEmergencyAvailableCount() {

        return bloodInventoryRepository
                .countByEmergencyAvailableAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // TOTAL AVAILABLE UNITS
    // ==========================================================

    public int getTotalAvailableUnits() {

        return safeInt(
                bloodInventoryRepository
                        .getTotalAvailableUnits()
        );
    }


    // ==========================================================
    // TOTAL RESERVED UNITS
    // ==========================================================

    public int getTotalReservedUnits() {

        return safeInt(
                bloodInventoryRepository
                        .getTotalReservedUnits()
        );
    }


    // ==========================================================
    // TOTAL EXPIRED UNITS
    // ==========================================================

    public int getTotalExpiredUnits() {

        return safeInt(
                bloodInventoryRepository
                        .getTotalExpiredUnits()
        );
    }


    // ==========================================================
    // TOTAL COLLECTED UNITS
    // ==========================================================

    public int getTotalCollectedUnits() {

        return safeInt(
                bloodInventoryRepository
                        .getTotalCollectedUnits()
        );
    }


    // ==========================================================
    // TOTAL ISSUED UNITS
    // ==========================================================

    public int getTotalIssuedUnits() {

        return safeInt(
                bloodInventoryRepository
                        .getTotalIssuedUnits()
        );
    }


    // ==========================================================
    // TOTAL DISCARDED UNITS
    // ==========================================================

    public int getTotalDiscardedUnits() {

        return safeInt(
                bloodInventoryRepository
                        .getTotalDiscardedUnits()
        );
    }


    // ==========================================================
    // AVAILABLE BY BLOOD GROUP
    // ==========================================================

    public int getAvailableUnitsByBloodGroup(
            BloodGroup bloodGroup) {

        validateBloodGroup(bloodGroup);

        return safeInt(
                bloodInventoryRepository
                        .getAvailableUnitsByBloodGroup(
                                bloodGroup
                        )
        );
    }


    // ==========================================================
    // AVAILABLE BY COMPONENT
    // ==========================================================

    public int getAvailableUnitsByBloodComponent(
            BloodComponent bloodComponent) {

        validateBloodComponent(bloodComponent);

        return safeInt(
                bloodInventoryRepository
                        .getAvailableUnitsByBloodComponent(
                                bloodComponent
                        )
        );
    }


    // ==========================================================
    // AVAILABLE BY BLOOD BANK
    // ==========================================================

    public int getAvailableUnitsByBloodBank(
            Long bloodBankId) {

        getActiveBloodBank(bloodBankId);

        return safeInt(
                bloodInventoryRepository
                        .getAvailableUnitsByBloodBank(
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // AVAILABLE BY BLOOD BANK + BLOOD GROUP
    // ==========================================================

    public int getAvailableUnitsByBloodBankAndBloodGroup(
            Long bloodBankId,
            BloodGroup bloodGroup) {

        getActiveBloodBank(bloodBankId);

        validateBloodGroup(bloodGroup);

        return safeInt(
                bloodInventoryRepository
                        .getAvailableUnitsByBloodBankAndBloodGroup(
                                bloodBankId,
                                bloodGroup
                        )
        );
    }


    // ==========================================================
    // AVAILABLE BY BLOOD BANK + GROUP + COMPONENT
    // ==========================================================

    public int getAvailableUnitsByBloodBankGroupAndComponent(
            Long bloodBankId,
            BloodGroup bloodGroup,
            BloodComponent bloodComponent) {

        getActiveBloodBank(bloodBankId);

        validateBloodGroup(bloodGroup);

        validateBloodComponent(bloodComponent);

        return safeInt(
                bloodInventoryRepository
                        .getAvailableUnitsByBloodBankGroupAndComponent(
                                bloodBankId,
                                bloodGroup,
                                bloodComponent
                        )
        );
    }


    // ==========================================================
    // HELPER - ACTIVE BLOOD BANK
    // ==========================================================

    private BloodBank getActiveBloodBank(
            Long bloodBankId) {

        validateId(bloodBankId);

        return bloodBankRepository
                .findByIdAndActive(
                        bloodBankId,
                        true
                )
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Active Blood Bank not found with ID: "
                                        + bloodBankId
                        )
                );
    }


    // ==========================================================
    // HELPER - VALIDATE ID
    // ==========================================================

    private void validateId(Long id) {

        if (id == null || id <= 0) {

            throw new BadRequestException(
                    "Invalid ID."
            );
        }
    }


    // ==========================================================
    // HELPER - VALIDATE UNITS
    // ==========================================================

    private void validateUnits(Integer units) {

        if (units == null || units <= 0) {

            throw new BadRequestException(
                    "Units must be greater than zero."
            );
        }
    }


    // ==========================================================
    // HELPER - VALIDATE NON-NEGATIVE
    // ==========================================================

    private void validateNonNegative(
            Integer value,
            String fieldName) {

        if (value == null || value < 0) {

            throw new BadRequestException(
                    fieldName
                            + " cannot be negative."
            );
        }
    }


    // ==========================================================
    // HELPER - VALIDATE SCORE
    // ==========================================================

    private void validateScore(
            Double score,
            String fieldName) {

        if (score == null ||
                score < 0 ||
                score > 100) {

            throw new BadRequestException(
                    fieldName
                            + " must be between 0 and 100."
            );
        }
    }


    // ==========================================================
    // HELPER - VALIDATE BLOOD GROUP
    // ==========================================================

    private void validateBloodGroup(
            BloodGroup bloodGroup) {

        if (bloodGroup == null) {

            throw new BadRequestException(
                    "Blood group is required."
            );
        }
    }


    // ==========================================================
    // HELPER - VALIDATE BLOOD COMPONENT
    // ==========================================================

    private void validateBloodComponent(
            BloodComponent bloodComponent) {

        if (bloodComponent == null) {

            throw new BadRequestException(
                    "Blood component is required."
            );
        }
    }


    // ==========================================================
    // HELPER - VALIDATE STORAGE CAPACITY
    // ==========================================================

    private void validateStorageCapacity(
            BloodInventory inventory,
            Integer availableUnits) {

        if (inventory == null ||
                availableUnits == null) {

            return;
        }

        Integer maximumCapacity =
                inventory.getMaximumStorageCapacity();

        if (maximumCapacity != null &&
                maximumCapacity > 0 &&
                availableUnits > maximumCapacity) {

            throw new BadRequestException(
                    "Available units cannot exceed "
                            + "maximum storage capacity."
            );
        }
    }


    // ==========================================================
    // HELPER - SAFE INTEGER
    // ==========================================================

    private int safeInt(Integer value) {

        return value == null ? 0 : value;
    }
}