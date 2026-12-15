package com.smartblood.backend.controller.donor;

import com.smartblood.backend.entity.donor.Donation;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.enums.donor.DonationStatus;
import com.smartblood.backend.service.donor.DonationService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/donations")
@CrossOrigin(origins = "*")
public class DonationController {

    private final DonationService donationService;

    public DonationController(DonationService donationService) {
        this.donationService = donationService;
    }

    // ==========================================
    // Create Donation
    // ==========================================

    @PostMapping("/donor/{donorId}/bloodbank/{bloodBankId}")
    public ResponseEntity<Donation> createDonation(
            @PathVariable Long donorId,
            @PathVariable Long bloodBankId,
            @RequestParam(required = false) Long hospitalId,
            @Valid @RequestBody Donation donation) {

        Donation savedDonation = donationService.createDonation(
                donorId,
                bloodBankId,
                hospitalId,
                donation
        );

        return new ResponseEntity<>(
                savedDonation,
                HttpStatus.CREATED
        );
    }

    // ==========================================
    // Get All Donations
    // ==========================================

    @GetMapping
    public ResponseEntity<List<Donation>> getAllDonations() {

        return ResponseEntity.ok(
                donationService.getAllDonations()
        );
    }

    // ==========================================
    // Get Donation By ID
    // ==========================================

    @GetMapping("/{id}")
    public ResponseEntity<Donation> getDonationById(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                donationService.getDonationById(id)
        );
    }

    // ==========================================
    // Update Donation
    // ==========================================

    @PutMapping("/{id}")
    public ResponseEntity<Donation> updateDonation(
            @PathVariable Long id,
            @Valid @RequestBody Donation donation) {

        return ResponseEntity.ok(
                donationService.updateDonation(
                        id,
                        donation
                )
        );
    }

    // ==========================================
    // Delete Donation
    // ==========================================

    @DeleteMapping("/{id}")
    public ResponseEntity<String> deleteDonation(
            @PathVariable Long id) {

        donationService.deleteDonation(id);

        return ResponseEntity.ok(
                "Donation deleted successfully."
        );
    }

    // ==========================================
    // Get Donations By Donor
    // ==========================================

    @GetMapping("/donor/{donorId}")
    public ResponseEntity<List<Donation>> getDonationsByDonor(
            @PathVariable Long donorId) {

        return ResponseEntity.ok(
                donationService.getDonationsByDonor(
                        donorId
                )
        );
    }

    // ==========================================
    // Get Donations By Blood Bank
    // ==========================================

    @GetMapping("/bloodbank/{bloodBankId}")
    public ResponseEntity<List<Donation>> getDonationsByBloodBank(
            @PathVariable Long bloodBankId) {

        return ResponseEntity.ok(
                donationService.getDonationsByBloodBank(
                        bloodBankId
                )
        );
    }

    // ==========================================
    // Get Donations By Hospital
    // ==========================================

    @GetMapping("/hospital/{hospitalId}")
    public ResponseEntity<List<Donation>> getDonationsByHospital(
            @PathVariable Long hospitalId) {

        return ResponseEntity.ok(
                donationService.getDonationsByHospital(
                        hospitalId
                )
        );
    }

    // ==========================================
    // Get Donations By Blood Group
    // ==========================================

    @GetMapping("/bloodgroup/{bloodGroup}")
    public ResponseEntity<List<Donation>> getDonationsByBloodGroup(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                donationService.getDonationsByBloodGroup(
                        bloodGroup
                )
        );
    }
    // ==========================================
    // Update Donation Status
    // ==========================================

    @PutMapping("/{id}/status/{donationStatus}")
    public ResponseEntity<Donation> updateDonationStatus(
            @PathVariable Long id,
            @PathVariable DonationStatus donationStatus) {

        return ResponseEntity.ok(
                donationService.updateDonationStatus(
                        id,
                        donationStatus
                )
        );
    }

    // ==========================================
    // Complete Donation
    // ==========================================

    @PutMapping("/{id}/complete")
    public ResponseEntity<Donation> completeDonation(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                donationService.completeDonation(id)
        );
    }

    // ==========================================
    // Cancel Donation
    // ==========================================

    @PutMapping("/{id}/cancel")
    public ResponseEntity<Donation> cancelDonation(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                donationService.cancelDonation(id)
        );
    }

    // ==========================================
    // Reject Donation
    // ==========================================

    @PutMapping("/{id}/reject")
    public ResponseEntity<Donation> rejectDonation(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                donationService.rejectDonation(id)
        );
    }

    // ==========================================
    // Generate Donation Certificate
    // ==========================================

    @PutMapping("/{id}/certificate")
    public ResponseEntity<Donation> generateCertificate(
            @PathVariable Long id) {

        return ResponseEntity.ok(
                donationService.generateCertificate(id)
        );
    }

    // ==========================================
    // Get Donations By Status
    // ==========================================

    @GetMapping("/status/{donationStatus}")
    public ResponseEntity<List<Donation>> getDonationsByStatus(
            @PathVariable DonationStatus donationStatus) {

        return ResponseEntity.ok(
                donationService.getDonationsByStatus(
                        donationStatus
                )
        );
    }

    // ==========================================
    // Get Emergency Donations
    // ==========================================

    @GetMapping("/emergency")
    public ResponseEntity<List<Donation>> getEmergencyDonations() {

        return ResponseEntity.ok(
                donationService.getEmergencyDonations()
        );
    }

    // ==========================================
    // Get First Time Donations
    // ==========================================

    @GetMapping("/first-time")
    public ResponseEntity<List<Donation>> getFirstTimeDonations() {

        return ResponseEntity.ok(
                donationService.getFirstTimeDonations()
        );
    }

    // ==========================================
    // Get Medically Eligible Donations
    // ==========================================

    @GetMapping("/eligible")
    public ResponseEntity<List<Donation>> getEligibleDonations() {

        return ResponseEntity.ok(
                donationService.getEligibleDonations()
        );
    }

    // ==========================================
    // Get Donations Between Dates
    // ==========================================

    @GetMapping("/between-dates")
    public ResponseEntity<List<Donation>> getDonationsBetweenDates(
            @RequestParam String startDate,
            @RequestParam String endDate) {

        return ResponseEntity.ok(
                donationService.getDonationsBetweenDates(
                        java.time.LocalDate.parse(startDate),
                        java.time.LocalDate.parse(endDate)
                )
        );
    }

    // ==========================================
    // Get Next Eligible Donations
    // ==========================================

    @GetMapping("/next-eligible")
    public ResponseEntity<List<Donation>> getNextEligibleDonations() {

        return ResponseEntity.ok(
                donationService.getNextEligibleDonations()
        );
    }
    // ==========================================
    // Dashboard Statistics
    // ==========================================

    @GetMapping("/count")
    public ResponseEntity<Long> getTotalDonations() {

        return ResponseEntity.ok(
                donationService.getTotalDonations()
        );
    }

    @GetMapping("/count/completed")
    public ResponseEntity<Long> getCompletedDonations() {

        return ResponseEntity.ok(
                donationService.getCompletedDonations()
        );
    }

    @GetMapping("/count/scheduled")
    public ResponseEntity<Long> getScheduledDonations() {

        return ResponseEntity.ok(
                donationService.getScheduledDonations()
        );
    }

    @GetMapping("/count/cancelled")
    public ResponseEntity<Long> getCancelledDonations() {

        return ResponseEntity.ok(
                donationService.getCancelledDonations()
        );
    }

    @GetMapping("/count/rejected")
    public ResponseEntity<Long> getRejectedDonations() {

        return ResponseEntity.ok(
                donationService.getRejectedDonations()
        );
    }

    @GetMapping("/count/emergency")
    public ResponseEntity<Long> getEmergencyDonationCount() {

        return ResponseEntity.ok(
                donationService.getEmergencyDonationCount()
        );
    }

    @GetMapping("/count/first-time")
    public ResponseEntity<Long> getFirstTimeDonationCount() {

        return ResponseEntity.ok(
                donationService.getFirstTimeDonationCount()
        );
    }

    @GetMapping("/count/bloodgroup/{bloodGroup}")
    public ResponseEntity<Long> getBloodGroupCount(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                donationService.getBloodGroupCount(
                        bloodGroup
                )
        );
    }

    // ==========================================
    // Units Statistics
    // ==========================================

    @GetMapping("/units")
    public ResponseEntity<Integer> getTotalUnitsDonated() {

        return ResponseEntity.ok(
                donationService.getTotalUnitsDonated()
        );
    }

    @GetMapping("/units/{bloodGroup}")
    public ResponseEntity<Integer> getUnitsDonatedByBloodGroup(
            @PathVariable BloodGroup bloodGroup) {

        return ResponseEntity.ok(
                donationService.getUnitsDonatedByBloodGroup(
                        bloodGroup
                )
        );
    }

}