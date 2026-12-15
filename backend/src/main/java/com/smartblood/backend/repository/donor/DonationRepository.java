package com.smartblood.backend.repository.donor;

import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.donor.Donation;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.entity.hospital.Hospital;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.enums.donor.DonationStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Repository
public interface DonationRepository extends JpaRepository<Donation, Long> {

    // ==========================================
    // Find by ID
    // ==========================================

    Optional<Donation> findByIdAndActive(
            Long id,
            Boolean active
    );

    // ==========================================
    // Donor
    // ==========================================

    List<Donation> findByDonorAndActive(
            Donor donor,
            Boolean active
    );

    // ==========================================
    // Blood Bank
    // ==========================================

    List<Donation> findByBloodBankAndActive(
            BloodBank bloodBank,
            Boolean active
    );

    // ==========================================
    // Hospital
    // ==========================================

    List<Donation> findByHospitalAndActive(
            Hospital hospital,
            Boolean active
    );

    // ==========================================
    // Blood Group
    // ==========================================

    List<Donation> findByBloodGroupAndActive(
            BloodGroup bloodGroup,
            Boolean active
    );

    // ==========================================
    // Donation Status
    // ==========================================

    List<Donation> findByDonationStatusAndActive(
            DonationStatus donationStatus,
            Boolean active
    );

    // ==========================================
    // Emergency Donations
    // ==========================================

    List<Donation> findByEmergencyDonationAndActive(
            Boolean emergencyDonation,
            Boolean active
    );

    // ==========================================
    // First Time Donors
    // ==========================================

    List<Donation> findByFirstTimeDonorAndActive(
            Boolean firstTimeDonor,
            Boolean active
    );

    // ==========================================
    // Medical Eligibility
    // ==========================================

    List<Donation> findByMedicallyEligibleAndActive(
            Boolean medicallyEligible,
            Boolean active
    );

    // ==========================================
    // Donation Date
    // ==========================================

    List<Donation> findByDonationDateBetweenAndActive(
            LocalDate startDate,
            LocalDate endDate,
            Boolean active
    );

    // ==========================================
    // Next Eligible Donation Date
    // ==========================================

    List<Donation> findByNextEligibleDonationDateBeforeAndActive(
            LocalDate date,
            Boolean active
    );

    // ==========================================
    // Active Records
    // ==========================================

    List<Donation> findByActive(Boolean active);

    // ==========================================
    // Dashboard Statistics
    // ==========================================

    long countByActive(Boolean active);

    long countByDonationStatus(
            DonationStatus donationStatus
    );

    long countByBloodGroup(
            BloodGroup bloodGroup
    );

    long countByEmergencyDonation(
            Boolean emergencyDonation
    );

    long countByFirstTimeDonor(
            Boolean firstTimeDonor
    );

    // ==========================================
    // Total Units Donated
    // ==========================================

    @Query("""
            SELECT COALESCE(SUM(d.unitsDonated),0)
            FROM Donation d
            WHERE d.active = true
            """)
    Integer getTotalUnitsDonated();

    // ==========================================
    // Units by Blood Group
    // ==========================================

    @Query("""
            SELECT COALESCE(SUM(d.unitsDonated),0)
            FROM Donation d
            WHERE d.bloodGroup = :bloodGroup
            AND d.active = true
            """)
    Integer getUnitsDonatedByBloodGroup(
            BloodGroup bloodGroup
    );

}