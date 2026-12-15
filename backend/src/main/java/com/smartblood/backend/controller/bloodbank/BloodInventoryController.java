package com.smartblood.backend.controller.bloodbank;

import com.smartblood.backend.dto.bloodbank.inventory.InventoryStatisticsResponse;
import com.smartblood.backend.entity.bloodbank.BloodInventory;
import com.smartblood.backend.enums.bloodbank.BloodComponent;
import com.smartblood.backend.enums.bloodbank.InventoryStatus;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.service.bloodbank.BloodInventoryService;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/blood-inventory")
@CrossOrigin(origins = "*")
public class BloodInventoryController {

    // ==========================================================
    // DEPENDENCY
    // ==========================================================

    private final BloodInventoryService bloodInventoryService;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public BloodInventoryController(
            BloodInventoryService bloodInventoryService) {

        this.bloodInventoryService = bloodInventoryService;
    }


    // ==========================================================
    // ADD INVENTORY
    // ==========================================================

    @PostMapping("/blood-bank/{bloodBankId}")
    public ResponseEntity<BloodInventory> addInventory(
            @PathVariable @Positive Long bloodBankId,
            @Valid @RequestBody BloodInventory inventory) {

        BloodInventory savedInventory =
                bloodInventoryService.addInventory(
                        bloodBankId,
                        inventory
                );

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(savedInventory);
    }


    // ==========================================================
    // GET ALL ACTIVE INVENTORY
    // ==========================================================

    @GetMapping
    public ResponseEntity<List<BloodInventory>> getAllInventory() {

        return ResponseEntity.ok(
                bloodInventoryService.getAllInventory()
        );
    }


    // ==========================================================
    // GET INVENTORY BY ID
    // ==========================================================

    @GetMapping("/{id}")
    public ResponseEntity<BloodInventory> getInventoryById(
            @PathVariable @Positive Long id) {

        return ResponseEntity.ok(
                bloodInventoryService.getInventoryById(id)
        );
    }


    // ==========================================================
    // GET INVENTORY BY BLOOD BANK
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}")
    public ResponseEntity<List<BloodInventory>>
    getInventoryByBloodBank(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getInventoryByBloodBank(bloodBankId)
        );
    }


    // ==========================================================
    // GET INVENTORY BY BLOOD GROUP
    // ==========================================================

    @GetMapping("/blood-group/{bloodGroup}")
    public ResponseEntity<List<BloodInventory>>
    getInventoryByBloodGroup(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getInventoryByBloodGroup(bloodGroup)
        );
    }


    // ==========================================================
    // GET INVENTORY BY COMPONENT
    // ==========================================================

    @GetMapping("/component/{bloodComponent}")
    public ResponseEntity<List<BloodInventory>>
    getInventoryByBloodComponent(
            @PathVariable BloodComponent bloodComponent) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getInventoryByBloodComponent(
                                bloodComponent
                        )
        );
    }


    // ==========================================================
    // GET INVENTORY BY GROUP + COMPONENT
    // ==========================================================

    @GetMapping(
            "/blood-bank/{bloodBankId}/blood-group/{bloodGroup}/component/{bloodComponent}"
    )
    public ResponseEntity<BloodInventory>
    getInventoryByBloodGroupAndComponent(
            @PathVariable @Positive Long bloodBankId,
            @PathVariable BloodGroup bloodGroup,
            @PathVariable BloodComponent bloodComponent) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getInventoryByBloodGroupAndComponent(
                                bloodBankId,
                                bloodGroup,
                                bloodComponent
                        )
        );
    }


    // ==========================================================
    // UPDATE INVENTORY
    // ==========================================================

    /*
     * @Valid is intentionally not used here.
     *
     * BloodInventory contains many mandatory fields.
     * The service handles the update logic and existing
     * partial-update behavior should not be disturbed.
     */

    @PutMapping("/{id}")
    public ResponseEntity<BloodInventory>
    updateInventory(
            @PathVariable @Positive Long id,
            @RequestBody BloodInventory inventory) {

        return ResponseEntity.ok(
                bloodInventoryService.updateInventory(
                        id,
                        inventory
                )
        );
    }


    // ==========================================================
    // DELETE INVENTORY - SOFT DELETE
    // ==========================================================

    @DeleteMapping("/{id}")
    public ResponseEntity<String> deleteInventory(
            @PathVariable @Positive Long id) {

        bloodInventoryService.deleteInventory(id);

        return ResponseEntity.ok(
                "Blood inventory deleted successfully."
        );
    }


    // ==========================================================
    // ADD UNITS
    // ==========================================================

    @PutMapping("/{id}/add-units/{units}")
    public ResponseEntity<BloodInventory> addUnits(
            @PathVariable @Positive Long id,
            @PathVariable @Positive Integer units) {

        return ResponseEntity.ok(
                bloodInventoryService.addUnits(
                        id,
                        units
                )
        );
    }


    // ==========================================================
    // REDUCE / ISSUE UNITS
    // ==========================================================

    @PutMapping("/{id}/reduce-units/{units}")
    public ResponseEntity<BloodInventory> reduceUnits(
            @PathVariable @Positive Long id,
            @PathVariable @Positive Integer units) {

        return ResponseEntity.ok(
                bloodInventoryService.reduceUnits(
                        id,
                        units
                )
        );
    }


    // ==========================================================
    // RESERVE UNITS
    // ==========================================================

    @PutMapping("/{id}/reserve-units/{units}")
    public ResponseEntity<BloodInventory> reserveUnits(
            @PathVariable @Positive Long id,
            @PathVariable @Positive Integer units) {

        return ResponseEntity.ok(
                bloodInventoryService.reserveUnits(
                        id,
                        units
                )
        );
    }


    // ==========================================================
    // RELEASE RESERVED UNITS
    // ==========================================================

    @PutMapping("/{id}/release-reserved/{units}")
    public ResponseEntity<BloodInventory>
    releaseReservedUnits(
            @PathVariable @Positive Long id,
            @PathVariable @Positive Integer units) {

        return ResponseEntity.ok(
                bloodInventoryService.releaseReservedUnits(
                        id,
                        units
                )
        );
    }


    // ==========================================================
    // ISSUE RESERVED UNITS
    // ==========================================================

    @PutMapping("/{id}/issue-reserved/{units}")
    public ResponseEntity<BloodInventory>
    issueReservedUnits(
            @PathVariable @Positive Long id,
            @PathVariable @Positive Integer units) {

        return ResponseEntity.ok(
                bloodInventoryService.issueReservedUnits(
                        id,
                        units
                )
        );
    }


    // ==========================================================
    // MARK UNITS AS EXPIRED
    // ==========================================================

    @PutMapping("/{id}/mark-expired/{units}")
    public ResponseEntity<BloodInventory>
    markExpiredUnits(
            @PathVariable @Positive Long id,
            @PathVariable @Positive Integer units) {

        return ResponseEntity.ok(
                bloodInventoryService.markExpiredUnits(
                        id,
                        units
                )
        );
    }


    // ==========================================================
    // DISCARD UNITS
    // ==========================================================

    @PutMapping("/{id}/discard/{units}")
    public ResponseEntity<BloodInventory>
    discardUnits(
            @PathVariable @Positive Long id,
            @PathVariable @Positive Integer units) {

        return ResponseEntity.ok(
                bloodInventoryService.discardUnits(
                        id,
                        units
                )
        );
    }


    // ==========================================================
    // SEARCH BY INVENTORY STATUS
    // ==========================================================

    @GetMapping("/status/{inventoryStatus}")
    public ResponseEntity<List<BloodInventory>>
    getInventoryByStatus(
            @PathVariable InventoryStatus inventoryStatus) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getInventoryByStatus(inventoryStatus)
        );
    }


    // ==========================================================
    // LOW STOCK INVENTORY
    // ==========================================================

    @GetMapping("/low-stock")
    public ResponseEntity<List<BloodInventory>>
    getLowStockInventory() {

        return ResponseEntity.ok(
                bloodInventoryService.getLowStockInventory()
        );
    }


    // ==========================================================
    // CRITICAL STOCK INVENTORY
    // ==========================================================

    @GetMapping("/critical-stock")
    public ResponseEntity<List<BloodInventory>>
    getCriticalStockInventory() {

        return ResponseEntity.ok(
                bloodInventoryService.getCriticalStockInventory()
        );
    }


    // ==========================================================
    // NEAR EXPIRY INVENTORY
    // ==========================================================

    @GetMapping("/near-expiry")
    public ResponseEntity<List<BloodInventory>>
    getNearExpiryInventory() {

        return ResponseEntity.ok(
                bloodInventoryService.getNearExpiryInventory()
        );
    }


    // ==========================================================
    // EMERGENCY AVAILABLE INVENTORY
    // ==========================================================

    @GetMapping("/emergency")
    public ResponseEntity<List<BloodInventory>>
    getEmergencyAvailableInventory() {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getEmergencyAvailableInventory()
        );
    }


    // ==========================================================
    // EXPIRED INVENTORY
    // ==========================================================

    @GetMapping("/expired")
    public ResponseEntity<List<BloodInventory>>
    getExpiredInventory() {

        return ResponseEntity.ok(
                bloodInventoryService.getExpiredInventory()
        );
    }


    // ==========================================================
    // EXPIRING SOON
    // ==========================================================

    @GetMapping("/expiring-soon")
    public ResponseEntity<List<BloodInventory>>
    getExpiringSoonInventory() {

        return ResponseEntity.ok(
                bloodInventoryService.getExpiringSoonInventory()
        );
    }


    // ==========================================================
    // AVAILABLE INVENTORY
    // ==========================================================

    @GetMapping("/available")
    public ResponseEntity<List<BloodInventory>>
    getAvailableInventory() {

        return ResponseEntity.ok(
                bloodInventoryService.getAvailableInventory()
        );
    }


    // ==========================================================
    // AVAILABLE BY BLOOD GROUP
    // ==========================================================

    @GetMapping("/available/blood-group/{bloodGroup}")
    public ResponseEntity<List<BloodInventory>>
    getAvailableInventoryByBloodGroup(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getAvailableInventoryByBloodGroup(
                                bloodGroup
                        )
        );
    }


    // ==========================================================
    // AVAILABLE BY GROUP + COMPONENT
    // ==========================================================

    @GetMapping(
            "/available/blood-group/{bloodGroup}/component/{bloodComponent}"
    )
    public ResponseEntity<List<BloodInventory>>
    getAvailableInventoryByBloodGroupAndComponent(
            @PathVariable BloodGroup bloodGroup,
            @PathVariable BloodComponent bloodComponent) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getAvailableInventoryByBloodGroupAndComponent(
                                bloodGroup,
                                bloodComponent
                        )
        );
    }


    // ==========================================================
    // BLOOD BANK INVENTORY
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}/inventory")
    public ResponseEntity<List<BloodInventory>>
    getBloodBankInventory(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getBloodBankInventory(bloodBankId)
        );
    }


    // ==========================================================
    // BLOOD BANK LOW STOCK
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}/low-stock")
    public ResponseEntity<List<BloodInventory>>
    getLowStockByBloodBank(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getLowStockByBloodBank(bloodBankId)
        );
    }


    // ==========================================================
    // BLOOD BANK CRITICAL STOCK
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}/critical-stock")
    public ResponseEntity<List<BloodInventory>>
    getCriticalStockByBloodBank(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getCriticalStockByBloodBank(bloodBankId)
        );
    }


    // ==========================================================
    // BLOOD BANK EXPIRING INVENTORY
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}/expiring-soon")
    public ResponseEntity<List<BloodInventory>>
    getExpiringInventoryByBloodBank(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getExpiringInventoryByBloodBank(
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // BLOOD BANK EXPIRED INVENTORY
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}/expired")
    public ResponseEntity<List<BloodInventory>>
    getExpiredInventoryByBloodBank(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getExpiredInventoryByBloodBank(
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // BLOOD BANK EMERGENCY INVENTORY
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}/emergency")
    public ResponseEntity<List<BloodInventory>>
    getEmergencyInventoryByBloodBank(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getEmergencyInventoryByBloodBank(
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // INVENTORY STATISTICS
    // ==========================================================

    @GetMapping("/blood-bank/{bloodBankId}/statistics")
    public ResponseEntity<InventoryStatisticsResponse>
    getInventoryStatistics(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getInventoryStatistics(bloodBankId)
        );
    }


    // ==========================================================
    // TOTAL INVENTORY RECORDS
    // ==========================================================

    @GetMapping("/statistics/total-records")
    public ResponseEntity<Long> getTotalInventoryRecords() {

        return ResponseEntity.ok(
                bloodInventoryService.getTotalInventoryRecords()
        );
    }


    // ==========================================================
    // BLOOD GROUP COUNT
    // ==========================================================

    @GetMapping("/statistics/blood-group/{bloodGroup}")
    public ResponseEntity<Long> getBloodGroupCount(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                bloodInventoryService.getBloodGroupCount(
                        bloodGroup
                )
        );
    }


    // ==========================================================
    // COMPONENT COUNT
    // ==========================================================

    @GetMapping("/statistics/component/{bloodComponent}")
    public ResponseEntity<Long> getBloodComponentCount(
            @PathVariable BloodComponent bloodComponent) {

        return ResponseEntity.ok(
                bloodInventoryService.getBloodComponentCount(
                        bloodComponent
                )
        );
    }


    // ==========================================================
    // STATUS COUNT
    // ==========================================================

    @GetMapping("/statistics/status/{inventoryStatus}")
    public ResponseEntity<Long> getInventoryStatusCount(
            @PathVariable InventoryStatus inventoryStatus) {

        return ResponseEntity.ok(
                bloodInventoryService.getInventoryStatusCount(
                        inventoryStatus
                )
        );
    }


    // ==========================================================
    // LOW STOCK COUNT
    // ==========================================================

    @GetMapping("/statistics/low-stock")
    public ResponseEntity<Long> getLowStockCount() {

        return ResponseEntity.ok(
                bloodInventoryService.getLowStockCount()
        );
    }


    // ==========================================================
    // CRITICAL STOCK COUNT
    // ==========================================================

    @GetMapping("/statistics/critical-stock")
    public ResponseEntity<Long> getCriticalStockCount() {

        return ResponseEntity.ok(
                bloodInventoryService.getCriticalStockCount()
        );
    }


    // ==========================================================
    // NEAR EXPIRY COUNT
    // ==========================================================

    @GetMapping("/statistics/near-expiry")
    public ResponseEntity<Long> getNearExpiryCount() {

        return ResponseEntity.ok(
                bloodInventoryService.getNearExpiryCount()
        );
    }


    // ==========================================================
    // EMERGENCY AVAILABLE COUNT
    // ==========================================================

    @GetMapping("/statistics/emergency")
    public ResponseEntity<Long> getEmergencyAvailableCount() {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getEmergencyAvailableCount()
        );
    }


    // ==========================================================
    // TOTAL AVAILABLE UNITS
    // ==========================================================

    @GetMapping("/statistics/available-units")
    public ResponseEntity<Integer> getTotalAvailableUnits() {

        return ResponseEntity.ok(
                bloodInventoryService.getTotalAvailableUnits()
        );
    }


    // ==========================================================
    // TOTAL RESERVED UNITS
    // ==========================================================

    @GetMapping("/statistics/reserved-units")
    public ResponseEntity<Integer> getTotalReservedUnits() {

        return ResponseEntity.ok(
                bloodInventoryService.getTotalReservedUnits()
        );
    }


    // ==========================================================
    // TOTAL EXPIRED UNITS
    // ==========================================================

    @GetMapping("/statistics/expired-units")
    public ResponseEntity<Integer> getTotalExpiredUnits() {

        return ResponseEntity.ok(
                bloodInventoryService.getTotalExpiredUnits()
        );
    }


    // ==========================================================
    // TOTAL COLLECTED UNITS
    // ==========================================================

    @GetMapping("/statistics/collected-units")
    public ResponseEntity<Integer> getTotalCollectedUnits() {

        return ResponseEntity.ok(
                bloodInventoryService.getTotalCollectedUnits()
        );
    }


    // ==========================================================
    // TOTAL ISSUED UNITS
    // ==========================================================

    @GetMapping("/statistics/issued-units")
    public ResponseEntity<Integer> getTotalIssuedUnits() {

        return ResponseEntity.ok(
                bloodInventoryService.getTotalIssuedUnits()
        );
    }


    // ==========================================================
    // TOTAL DISCARDED UNITS
    // ==========================================================

    @GetMapping("/statistics/discarded-units")
    public ResponseEntity<Integer> getTotalDiscardedUnits() {

        return ResponseEntity.ok(
                bloodInventoryService.getTotalDiscardedUnits()
        );
    }


    // ==========================================================
    // AVAILABLE UNITS BY BLOOD GROUP
    // ==========================================================

    @GetMapping(
            "/statistics/available/blood-group/{bloodGroup}"
    )
    public ResponseEntity<Integer>
    getAvailableUnitsByBloodGroup(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getAvailableUnitsByBloodGroup(
                                bloodGroup
                        )
        );
    }


    // ==========================================================
    // AVAILABLE UNITS BY COMPONENT
    // ==========================================================

    @GetMapping(
            "/statistics/available/component/{bloodComponent}"
    )
    public ResponseEntity<Integer>
    getAvailableUnitsByBloodComponent(
            @PathVariable BloodComponent bloodComponent) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getAvailableUnitsByBloodComponent(
                                bloodComponent
                        )
        );
    }


    // ==========================================================
    // AVAILABLE UNITS BY BLOOD BANK
    // ==========================================================

    @GetMapping(
            "/statistics/available/blood-bank/{bloodBankId}"
    )
    public ResponseEntity<Integer>
    getAvailableUnitsByBloodBank(
            @PathVariable @Positive Long bloodBankId) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getAvailableUnitsByBloodBank(
                                bloodBankId
                        )
        );
    }


    // ==========================================================
    // AVAILABLE UNITS BY BANK + GROUP
    // ==========================================================

    @GetMapping(
            "/statistics/available/blood-bank/{bloodBankId}/blood-group/{bloodGroup}"
    )
    public ResponseEntity<Integer>
    getAvailableUnitsByBloodBankAndBloodGroup(
            @PathVariable @Positive Long bloodBankId,
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getAvailableUnitsByBloodBankAndBloodGroup(
                                bloodBankId,
                                bloodGroup
                        )
        );
    }


    // ==========================================================
    // AVAILABLE UNITS BY BANK + GROUP + COMPONENT
    // ==========================================================

    @GetMapping(
            "/statistics/available/blood-bank/{bloodBankId}/blood-group/{bloodGroup}/component/{bloodComponent}"
    )
    public ResponseEntity<Integer>
    getAvailableUnitsByBloodBankGroupAndComponent(
            @PathVariable @Positive Long bloodBankId,
            @PathVariable BloodGroup bloodGroup,
            @PathVariable BloodComponent bloodComponent) {

        return ResponseEntity.ok(
                bloodInventoryService
                        .getAvailableUnitsByBloodBankGroupAndComponent(
                                bloodBankId,
                                bloodGroup,
                                bloodComponent
                        )
        );
    }


    // ==========================================================
    // NOTE:
    //
    // getReservedUnitsByBloodBank() has intentionally NOT been
    // included here because the current
    // BloodInventoryService does not expose that method.
    //
    // This prevents the controller from calling a nonexistent
    // service method and keeps the current working APIs intact.
    //
    // ==========================================================
}