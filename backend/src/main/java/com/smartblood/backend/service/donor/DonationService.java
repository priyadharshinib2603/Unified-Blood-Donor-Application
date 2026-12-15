package com.smartblood.backend.service.donor;

import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.bloodbank.BloodInventory;
import com.smartblood.backend.entity.donor.Donation;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.entity.hospital.Hospital;
import com.smartblood.backend.enums.bloodbank.BloodComponent;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.enums.donor.DonationStatus;
import com.smartblood.backend.repository.bloodbank.BloodBankRepository;
import com.smartblood.backend.repository.bloodbank.BloodInventoryRepository;
import com.smartblood.backend.repository.donor.DonationRepository;
import com.smartblood.backend.repository.donor.DonorRepository;
import com.smartblood.backend.repository.hospital.HospitalRepository;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;
import com.smartblood.backend.exception.ResourceNotFoundException;
import java.time.LocalDate;
import java.util.List;

@Service
public class DonationService {

    private final DonationRepository donationRepository;
    private final DonorRepository donorRepository;
    private final BloodBankRepository bloodBankRepository;
    private final HospitalRepository hospitalRepository;
    private final BloodInventoryRepository bloodInventoryRepository;

    public DonationService(
            DonationRepository donationRepository,
            DonorRepository donorRepository,
            BloodBankRepository bloodBankRepository,
            HospitalRepository hospitalRepository,
            BloodInventoryRepository bloodInventoryRepository) {

        this.donationRepository = donationRepository;
        this.donorRepository = donorRepository;
        this.bloodBankRepository = bloodBankRepository;
        this.hospitalRepository = hospitalRepository;
        this.bloodInventoryRepository = bloodInventoryRepository;
    }

    // ==========================================
    // Create Donation
    // ==========================================

    @Transactional
    public Donation createDonation(
            Long donorId,
            Long bloodBankId,
            Long hospitalId,
            Donation donation) {

        Donor donor = donorRepository
                .findByIdAndActive(donorId, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Donor not found with ID : " + donorId));

        BloodBank bloodBank = bloodBankRepository
                .findByIdAndActive(bloodBankId, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Blood Bank not found with ID : " + bloodBankId));

        Hospital hospital = null;

        if (hospitalId != null) {

            hospital = hospitalRepository
                    .findByIdAndActive(hospitalId, true)
                    .orElseThrow(() ->
                            new ResourceNotFoundException(
                                    "Hospital not found with ID : " + hospitalId));
        }

        donation.setDonor(donor);
        donation.setBloodBank(bloodBank);
        donation.setHospital(hospital);

        return donationRepository.save(donation);
    }

    // ==========================================
    // Get All Donations
    // ==========================================

    public List<Donation> getAllDonations() {

        return donationRepository.findByActive(true);
    }

    // ==========================================
    // Get Donation By ID
    // ==========================================

    public Donation getDonationById(Long id) {

        return donationRepository
                .findByIdAndActive(id, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Donation not found with ID : " + id));
    }

    // ==========================================
    // Get Donations By Donor
    // ==========================================

    public List<Donation> getDonationsByDonor(
            Long donorId) {

        Donor donor = donorRepository
                .findByIdAndActive(donorId, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Donor not found with ID : " + donorId));

        return donationRepository
                .findByDonorAndActive(
                        donor,
                        true
                );
    }

    // ==========================================
    // Get Donations By Blood Bank
    // ==========================================

    public List<Donation> getDonationsByBloodBank(
            Long bloodBankId) {

        BloodBank bloodBank = bloodBankRepository
                .findByIdAndActive(bloodBankId, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Blood Bank not found with ID : " + bloodBankId));

        return donationRepository
                .findByBloodBankAndActive(
                        bloodBank,
                        true
                );
    }

    // ==========================================
    // Get Donations By Hospital
    // ==========================================

    public List<Donation> getDonationsByHospital(
            Long hospitalId) {

        Hospital hospital = hospitalRepository
                .findByIdAndActive(hospitalId, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Hospital not found with ID : " + hospitalId));

        return donationRepository
                .findByHospitalAndActive(
                        hospital,
                        true
                );
    }

    // ==========================================
    // Update Donation
    // ==========================================

    @Transactional
    public Donation updateDonation(
            Long id,
            Donation updatedDonation) {

        Donation donation = getDonationById(id);

        donation.setBloodGroup(updatedDonation.getBloodGroup());
        donation.setUnitsDonated(updatedDonation.getUnitsDonated());

        donation.setDonationDate(
                updatedDonation.getDonationDate());

        donation.setNextEligibleDonationDate(
                updatedDonation.getNextEligibleDonationDate());

        donation.setDonorWeight(
                updatedDonation.getDonorWeight());

        donation.setHemoglobinLevel(
                updatedDonation.getHemoglobinLevel());

        donation.setMedicallyEligible(
                updatedDonation.getMedicallyEligible());

        donation.setRemarks(
                updatedDonation.getRemarks());

        donation.setEmergencyDonation(
                updatedDonation.getEmergencyDonation());

        donation.setFirstTimeDonor(
                updatedDonation.getFirstTimeDonor());

        donation.setDonorReliabilityScore(
                updatedDonation.getDonorReliabilityScore());

        donation.setCertificateGenerated(
                updatedDonation.getCertificateGenerated());

        donation.setCertificateNumber(
                updatedDonation.getCertificateNumber());

        return donationRepository.save(donation);
    }
    // ==========================================
    // Soft Delete Donation
    // ==========================================

    @Transactional
    public void deleteDonation(Long id) {

        Donation donation = getDonationById(id);

        donation.setActive(false);

        donationRepository.save(donation);
    }

    // ==========================================
    // Update Donation Status
    // ==========================================

    @Transactional
    public Donation updateDonationStatus(
            Long id,
            DonationStatus donationStatus) {

        Donation donation = getDonationById(id);

        donation.setDonationStatus(donationStatus);

        if (donationStatus == DonationStatus.COMPLETED) {

            updateBloodInventory(donation);
        }

        return donationRepository.save(donation);
    }

    // ==========================================
    // Complete Donation
    // ==========================================

    @Transactional
    public Donation completeDonation(Long id) {

        Donation donation = getDonationById(id);

        donation.setDonationStatus(DonationStatus.COMPLETED);

        updateBloodInventory(donation);

        return donationRepository.save(donation);
    }

    // ==========================================
    // Cancel Donation
    // ==========================================

    @Transactional
    public Donation cancelDonation(Long id) {

        Donation donation = getDonationById(id);

        donation.setDonationStatus(DonationStatus.CANCELLED);

        return donationRepository.save(donation);
    }

    // ==========================================
    // Reject Donation
    // ==========================================

    @Transactional
    public Donation rejectDonation(Long id) {

        Donation donation = getDonationById(id);

        donation.setDonationStatus(DonationStatus.REJECTED);

        return donationRepository.save(donation);
    }

    // ==========================================
    // Generate Donation Certificate
    // ==========================================

    @Transactional
    public Donation generateCertificate(Long id) {

        Donation donation = getDonationById(id);

        donation.setCertificateGenerated(true);

        donation.setCertificateNumber(
                "CERT-" +
                        donation.getId() +
                        "-" +
                        System.currentTimeMillis());

        return donationRepository.save(donation);
    }

    // ==========================================
    // Update Blood Inventory
    // ==========================================

    @Transactional
    private void updateBloodInventory(
            Donation donation) {

        BloodInventory inventory =
                bloodInventoryRepository
                        .findByBloodBankAndBloodGroupAndBloodComponentAndActive(
                                donation.getBloodBank(),
                                donation.getBloodGroup(),
                                BloodComponent.WHOLE_BLOOD,
                                true
                        )
                        .orElse(null);

        if (inventory == null) {

            inventory = new BloodInventory();

            inventory.setBloodBank(
                    donation.getBloodBank());

            inventory.setBloodGroup(
                    donation.getBloodGroup());

            inventory.setBloodComponent(
                    BloodComponent.WHOLE_BLOOD);

            inventory.setAvailableUnits(
                    donation.getUnitsDonated());

            inventory.setCollectionDate(
                    donation.getDonationDate());

            inventory.setExpiryDate(
                    donation.getDonationDate().plusDays(35));

            inventory.setLastRestocked(
                    donation.getDonationDate());

        } else {

            inventory.setAvailableUnits(
                    inventory.getAvailableUnits()
                            + donation.getUnitsDonated());

            inventory.setTotalCollectedUnits(
                    inventory.getTotalCollectedUnits()
                            + donation.getUnitsDonated());

            inventory.setLastRestocked(
                    LocalDate.now());
        }

        bloodInventoryRepository.save(inventory);
    }
    // ==========================================
    // Get Donations By Blood Group
    // ==========================================

    public List<Donation> getDonationsByBloodGroup(
            BloodGroup bloodGroup) {

        return donationRepository.findByBloodGroupAndActive(
                bloodGroup,
                true
        );
    }

    // ==========================================
    // Get Donations By Status
    // ==========================================

    public List<Donation> getDonationsByStatus(
            DonationStatus donationStatus) {

        return donationRepository.findByDonationStatusAndActive(
                donationStatus,
                true
        );
    }

    // ==========================================
    // Get Emergency Donations
    // ==========================================

    public List<Donation> getEmergencyDonations() {

        return donationRepository.findByEmergencyDonationAndActive(
                true,
                true
        );
    }

    // ==========================================
    // Get First Time Donations
    // ==========================================

    public List<Donation> getFirstTimeDonations() {

        return donationRepository.findByFirstTimeDonorAndActive(
                true,
                true
        );
    }

    // ==========================================
    // Get Eligible Donors
    // ==========================================

    public List<Donation> getEligibleDonations() {

        return donationRepository.findByMedicallyEligibleAndActive(
                true,
                true
        );
    }

    // ==========================================
    // Get Donations Between Dates
    // ==========================================

    public List<Donation> getDonationsBetweenDates(
            LocalDate startDate,
            LocalDate endDate) {

        return donationRepository.findByDonationDateBetweenAndActive(
                startDate,
                endDate,
                true
        );
    }

    // ==========================================
    // Get Next Eligible Donations
    // ==========================================

    public List<Donation> getNextEligibleDonations() {

        return donationRepository
                .findByNextEligibleDonationDateBeforeAndActive(
                        LocalDate.now(),
                        true
                );
    }

    // ==========================================
    // Dashboard Statistics
    // ==========================================

    public long getTotalDonations() {

        return donationRepository.countByActive(true);
    }

    public long getCompletedDonations() {

        return donationRepository.countByDonationStatus(
                DonationStatus.COMPLETED
        );
    }

    public long getScheduledDonations() {

        return donationRepository.countByDonationStatus(
                DonationStatus.SCHEDULED
        );
    }

    public long getCancelledDonations() {

        return donationRepository.countByDonationStatus(
                DonationStatus.CANCELLED
        );
    }

    public long getRejectedDonations() {

        return donationRepository.countByDonationStatus(
                DonationStatus.REJECTED
        );
    }

    public long getEmergencyDonationCount() {

        return donationRepository.countByEmergencyDonation(
                true
        );
    }

    public long getFirstTimeDonationCount() {

        return donationRepository.countByFirstTimeDonor(
                true
        );
    }

    public long getBloodGroupCount(
            BloodGroup bloodGroup) {

        return donationRepository.countByBloodGroup(
                bloodGroup
        );
    }

    // ==========================================
    // Units Statistics
    // ==========================================

    public int getTotalUnitsDonated() {

        Integer total =
                donationRepository.getTotalUnitsDonated();

        return total == null ? 0 : total;
    }

    public int getUnitsDonatedByBloodGroup(
            BloodGroup bloodGroup) {

        Integer total =
                donationRepository.getUnitsDonatedByBloodGroup(
                        bloodGroup
                );

        return total == null ? 0 : total;
    }

}
