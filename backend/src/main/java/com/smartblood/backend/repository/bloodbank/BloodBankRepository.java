package com.smartblood.backend.repository.bloodbank;

import com.smartblood.backend.entity.User;
import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.hospital.Hospital;

import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;


/**
 * ==========================================================
 * BLOOD BANK REPOSITORY
 * ==========================================================
 *
 * Handles database operations for BloodBank entity.
 *
 * Responsibilities:
 *
 * 1. Registration
 * 2. User mapping
 * 3. Profile retrieval
 * 4. Duplicate checking
 * 5. Location search
 * 6. Facility search
 * 7. Verification search
 * 8. Status search
 * 9. Storage capacity search
 * 10. Dashboard statistics
 *
 * ==========================================================
 */

@Repository
public interface BloodBankRepository
        extends JpaRepository<BloodBank, Long> {


    // ==========================================================
    // ID + ACTIVE
    // ==========================================================

    Optional<BloodBank> findByIdAndActive(
            Long id,
            Boolean active
    );


    // ==========================================================
    // USER / AUTHENTICATION
    // ==========================================================

    Optional<BloodBank> findByUser(
            User user
    );


    Optional<BloodBank> findByUser_Id(
            Long userId
    );


    Optional<BloodBank> findByUser_Email(
            String email
    );


    Optional<BloodBank> findByUser_EmailAndActive(
            String email,
            Boolean active
    );


    // ==========================================================
    // EMAIL
    // ==========================================================

    Optional<BloodBank> findByEmail(
            String email
    );


    Optional<BloodBank> findByEmailAndActive(
            String email,
            Boolean active
    );


    boolean existsByEmail(
            String email
    );


    boolean existsByEmailAndIdNot(
            String email,
            Long id
    );


    // ==========================================================
    // PHONE NUMBER
    // ==========================================================

    Optional<BloodBank> findByPhoneNumber(
            String phoneNumber
    );


    Optional<BloodBank> findByPhoneNumberAndActive(
            String phoneNumber,
            Boolean active
    );


    boolean existsByPhoneNumber(
            String phoneNumber
    );


    boolean existsByPhoneNumberAndIdNot(
            String phoneNumber,
            Long id
    );


    // ==========================================================
    // REGISTRATION NUMBER
    // ==========================================================

    Optional<BloodBank> findByRegistrationNumber(
            String registrationNumber
    );


    Optional<BloodBank> findByRegistrationNumberAndActive(
            String registrationNumber,
            Boolean active
    );


    boolean existsByRegistrationNumber(
            String registrationNumber
    );


    boolean existsByRegistrationNumberAndIdNot(
            String registrationNumber,
            Long id
    );


    // ==========================================================
    // LICENSE NUMBER
    // ==========================================================

    Optional<BloodBank> findByLicenseNumber(
            String licenseNumber
    );


    Optional<BloodBank> findByLicenseNumberAndActive(
            String licenseNumber,
            Boolean active
    );


    boolean existsByLicenseNumber(
            String licenseNumber
    );


    boolean existsByLicenseNumberAndIdNot(
            String licenseNumber,
            Long id
    );


    // ==========================================================
    // BLOOD BANK NAME
    // ==========================================================

    List<BloodBank> findByBloodBankNameAndActive(
            String bloodBankName,
            Boolean active
    );


    // ==========================================================
    // BLOOD BANK TYPE
    // ==========================================================

    List<BloodBank> findByBloodBankTypeAndActive(
            BloodBankType bloodBankType,
            Boolean active
    );


    // ==========================================================
    // HOSPITAL
    // ==========================================================

    List<BloodBank> findByHospitalAndActive(
            Hospital hospital,
            Boolean active
    );


    List<BloodBank> findByHospital_IdAndActive(
            Long hospitalId,
            Boolean active
    );


    // ==========================================================
    // LOCATION SEARCH
    // ==========================================================

    List<BloodBank> findByCityAndActive(
            String city,
            Boolean active
    );


    List<BloodBank> findByDistrictAndActive(
            String district,
            Boolean active
    );


    List<BloodBank> findByStateAndActive(
            String state,
            Boolean active
    );


    List<BloodBank> findByPincodeAndActive(
            String pincode,
            Boolean active
    );


    // ==========================================================
    // FACILITY SEARCH
    // ==========================================================

    List<BloodBank>
    findByComponentSeparationAvailableAndActive(
            Boolean componentSeparationAvailable,
            Boolean active
    );


    List<BloodBank>
    findByEmergencyServiceAvailableAndActive(
            Boolean emergencyServiceAvailable,
            Boolean active
    );


    List<BloodBank>
    findByStorageFacilityAvailableAndActive(
            Boolean storageFacilityAvailable,
            Boolean active
    );


    List<BloodBank>
    findByIs24x7AvailableAndActive(
            Boolean is24x7Available,
            Boolean active
    );


    // ==========================================================
    // EMERGENCY LEVEL
    // ==========================================================

    List<BloodBank>
    findByEmergencyLevelAndActive(
            Integer emergencyLevel,
            Boolean active
    );


    // ==========================================================
    // BLOOD BANK STATUS
    // ==========================================================

    List<BloodBank>
    findByBloodBankStatusAndActive(
            BloodBankStatus bloodBankStatus,
            Boolean active
    );


    // ==========================================================
    // VERIFICATION STATUS
    // ==========================================================

    List<BloodBank>
    findByVerificationStatusAndActive(
            HospitalVerificationStatus verificationStatus,
            Boolean active
    );


    // ==========================================================
    // ACTIVE BLOOD BANKS
    // ==========================================================

    List<BloodBank> findByActive(
            Boolean active
    );


    // ==========================================================
    // ACTIVE + VERIFIED
    // ==========================================================

    List<BloodBank>
    findByActiveAndVerificationStatus(
            Boolean active,
            HospitalVerificationStatus verificationStatus
    );


    // ==========================================================
    // ACTIVE + BLOOD BANK STATUS
    // ==========================================================

    List<BloodBank>
    findByActiveAndBloodBankStatus(
            Boolean active,
            BloodBankStatus bloodBankStatus
    );


    // ==========================================================
    // DASHBOARD COUNTS
    // ==========================================================

    long countByActive(
            Boolean active
    );


    long countByBloodBankStatus(
            BloodBankStatus bloodBankStatus
    );


    long countByVerificationStatus(
            HospitalVerificationStatus verificationStatus
    );


    long countByBloodBankType(
            BloodBankType bloodBankType
    );


    long countByCity(
            String city
    );


    long countByDistrict(
            String district
    );


    long countByState(
            String state
    );


    // ==========================================================
    // FACILITY COUNTS
    // ==========================================================

    long countByComponentSeparationAvailable(
            Boolean componentSeparationAvailable
    );


    long countByEmergencyServiceAvailable(
            Boolean emergencyServiceAvailable
    );


    long countByStorageFacilityAvailable(
            Boolean storageFacilityAvailable
    );


    long countByIs24x7Available(
            Boolean is24x7Available
    );


    // ==========================================================
    // EMERGENCY LEVEL COUNT
    // ==========================================================

    long countByEmergencyLevel(
            Integer emergencyLevel
    );


    // ==========================================================
    // AVAILABLE STORAGE CAPACITY
    // ==========================================================

    List<BloodBank>
    findByAvailableStorageCapacityGreaterThanAndActive(
            Integer minimumCapacity,
            Boolean active
    );


    // ==========================================================
    // TOTAL STORAGE CAPACITY
    // ==========================================================

    List<BloodBank>
    findByTotalStorageCapacityGreaterThanAndActive(
            Integer minimumCapacity,
            Boolean active
    );
}