package com.smartblood.backend.controller.donor;

import com.smartblood.backend.dto.common.DonorDistanceDTO;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.service.donor.DonorService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/donors")
public class DonorController {

    private final DonorService donorService;

    public DonorController(DonorService donorService) {
        this.donorService = donorService;
    }

    // =========================
    // Register Donor
    // =========================

    @PostMapping
    public ResponseEntity<Donor> saveDonor(
            @Valid @RequestBody Donor donor) {

        Donor savedDonor = donorService.saveDonor(donor);

        return new ResponseEntity<>(savedDonor, HttpStatus.CREATED);
    }

    // =========================
    // Get All Donors
    // =========================

    @GetMapping
    public ResponseEntity<List<Donor>> getAllDonors() {

        return ResponseEntity.ok(
                donorService.getAllDonors()
        );
    }

    // =========================
    // Get Donor By ID
    // =========================

    @GetMapping("/{id}")
    public ResponseEntity<Donor> getDonorById(
            @PathVariable Long id) {

        Donor donor = donorService.getDonorById(id);

        return ResponseEntity.ok(donor);
    }

    // =========================
    // Update Donor
    // =========================

    @PutMapping("/{id}")
    public ResponseEntity<Donor> updateDonor(
            @PathVariable Long id,
            @Valid @RequestBody Donor donor) {

        Donor updatedDonor = donorService.updateDonor(id, donor);

        return ResponseEntity.ok(updatedDonor);
    }

    // =========================
    // Delete Donor
    // =========================

    @DeleteMapping("/{id}")
    public ResponseEntity<String> deleteDonor(
            @PathVariable Long id) {

        donorService.deleteDonor(id);

        return ResponseEntity.ok(
                "Donor deleted successfully."
        );
    }

    // =========================
    // Search By Blood Group
    // =========================

    @GetMapping("/bloodgroup/{bloodGroup}")
    public ResponseEntity<List<Donor>> getDonorsByBloodGroup(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                donorService.getDonorsByBloodGroup(bloodGroup)
        );
    }

    // =========================
    // Search By City
    // =========================

    @GetMapping("/city/{city}")
    public ResponseEntity<List<Donor>> getDonorsByCity(
            @PathVariable String city) {

        return ResponseEntity.ok(
                donorService.getDonorsByCity(city)
        );
    }

    // =========================
    // Eligible Donors
    // =========================

    @GetMapping("/eligible")
    public ResponseEntity<List<Donor>> getEligibleDonors() {

        return ResponseEntity.ok(
                donorService.getEligibleDonors()
        );
    }

    // =========================
    // Search Eligible Donors
    // =========================

    @GetMapping("/search/{bloodGroup}")
    public ResponseEntity<List<Donor>> getEligibleDonorsByBloodGroup(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                donorService.getEligibleDonorsByBloodGroup(
                        bloodGroup
                )
        );
    }

    // =========================
    // Search Eligible Donors By City
    // =========================

    @GetMapping("/search/{bloodGroup}/{city}")
    public ResponseEntity<List<Donor>> getEligibleDonorsByBloodGroupAndCity(
            @PathVariable BloodGroup bloodGroup,
            @PathVariable String city) {

        return ResponseEntity.ok(
                donorService.getEligibleDonorsByBloodGroupAndCity(
                        bloodGroup,
                        city
                )
        );
    }

    // =========================
    // Find Nearest Donors
    // =========================

    @GetMapping("/nearest")
    public ResponseEntity<List<DonorDistanceDTO>> getNearestDonors(
            @RequestParam double lat,
            @RequestParam double lon) {

        return ResponseEntity.ok(
                donorService.findNearestDonors(
                        lat,
                        lon
                )
        );
    }

    // =========================
    // Find Donors Within Radius
    // =========================

    @GetMapping("/radius")
    public ResponseEntity<List<DonorDistanceDTO>> getDonorsWithinRadius(
            @RequestParam double lat,
            @RequestParam double lon,
            @RequestParam double radius) {

        return ResponseEntity.ok(
                donorService.findDonorsWithinRadius(
                        lat,
                        lon,
                        radius
                )
        );
    }

    // =========================
    // Emergency Blood Search
    // =========================

    @GetMapping("/emergency")
    public ResponseEntity<List<DonorDistanceDTO>> getEmergencyDonors(
            @RequestParam BloodGroup bloodGroup,
            @RequestParam double lat,
            @RequestParam double lon,
            @RequestParam double radius) {

        return ResponseEntity.ok(
                donorService.findEmergencyDonors(
                        bloodGroup,
                        lat,
                        lon,
                        radius
                )
        );
    }
}