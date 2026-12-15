package com.smartblood.backend.service.bloodbank;


import com.smartblood.backend.dto.bloodbank.request.BloodBankRegisterRequest;
import com.smartblood.backend.dto.bloodbank.request.UpdateBloodBankRequest;

import com.smartblood.backend.dto.bloodbank.response.BloodBankDashboardResponse;
import com.smartblood.backend.dto.bloodbank.response.BloodBankProfileResponse;
import com.smartblood.backend.dto.bloodbank.response.BloodBankRegisterResponse;

import com.smartblood.backend.entity.User;
import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.hospital.Hospital;

import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.common.UserRole;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import com.smartblood.backend.exception.DuplicateResourceException;
import com.smartblood.backend.exception.ResourceNotFoundException;

import com.smartblood.backend.mapper.bloodbank.BloodBankMapper;

import com.smartblood.backend.repository.UserRepository;
import com.smartblood.backend.repository.bloodbank.BloodBankRepository;

import jakarta.transaction.Transactional;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.List;


/**
 * ==========================================================
 * BLOOD BANK SERVICE
 * ==========================================================
 *
 * Handles business logic related to Blood Banks.
 *
 * Responsibilities:
 *
 * 1. Registration
 * 2. Profile management
 * 3. Dashboard
 * 4. Verification
 * 5. Status management
 * 6. Search
 * 7. Facility search
 * 8. Storage capacity search
 * 9. Dashboard statistics
 *
 * ==========================================================
 */

@Service
public class BloodBankService {


    // ==========================================================
    // DEPENDENCIES
    // ==========================================================

    private final BloodBankRepository bloodBankRepository;

    private final UserRepository userRepository;

    private final PasswordEncoder passwordEncoder;

    private final BloodBankMapper bloodBankMapper;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public BloodBankService(
            BloodBankRepository bloodBankRepository,
            UserRepository userRepository,
            PasswordEncoder passwordEncoder,
            BloodBankMapper bloodBankMapper) {

        this.bloodBankRepository = bloodBankRepository;

        this.userRepository = userRepository;

        this.passwordEncoder = passwordEncoder;

        this.bloodBankMapper = bloodBankMapper;
    }


    // ==========================================================
    // REGISTER BLOOD BANK
    // ==========================================================

    @Transactional
    public BloodBankRegisterResponse registerBloodBank(
            BloodBankRegisterRequest request) {

        if (request == null) {

            throw new IllegalArgumentException(
                    "Blood Bank registration request cannot be null."
            );
        }


        // ======================================================
        // PASSWORD VALIDATION
        // ======================================================

        if (request.getPassword() == null ||
                request.getConfirmPassword() == null) {

            throw new IllegalArgumentException(
                    "Password and confirm password are required."
            );
        }


        if (!request.getPassword()
                .equals(request.getConfirmPassword())) {

            throw new IllegalArgumentException(
                    "Password and confirm password do not match."
            );
        }


        // ======================================================
        // EMAIL VALIDATION
        // ======================================================

        if (request.getEmail() == null ||
                request.getEmail().trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "Email cannot be empty."
            );
        }


        if (userRepository.existsByEmail(
                request.getEmail())) {

            throw new DuplicateResourceException(
                    "User with this email already exists."
            );
        }


        if (bloodBankRepository.existsByEmail(
                request.getEmail())) {

            throw new DuplicateResourceException(
                    "Blood Bank with this email already exists."
            );
        }


        // ======================================================
        // PHONE VALIDATION
        // ======================================================

        if (request.getPhoneNumber() != null &&
                bloodBankRepository.existsByPhoneNumber(
                        request.getPhoneNumber())) {

            throw new DuplicateResourceException(
                    "Blood Bank with this phone number already exists."
            );
        }


        // ======================================================
        // REGISTRATION NUMBER
        // ======================================================

        if (request.getRegistrationNumber() != null &&
                !request.getRegistrationNumber()
                        .trim()
                        .isEmpty() &&
                bloodBankRepository
                        .existsByRegistrationNumber(
                                request.getRegistrationNumber()
                        )) {

            throw new DuplicateResourceException(
                    "Blood Bank with this registration number already exists."
            );
        }


        // ======================================================
        // LICENSE NUMBER
        // ======================================================

        if (request.getLicenseNumber() != null &&
                bloodBankRepository.existsByLicenseNumber(
                        request.getLicenseNumber())) {

            throw new DuplicateResourceException(
                    "Blood Bank with this license number already exists."
            );
        }


        // ======================================================
        // CREATE USER
        // ======================================================

        User user = new User();

        user.setEmail(
                request.getEmail()
        );

        user.setPassword(
                passwordEncoder.encode(
                        request.getPassword()
                )
        );

        user.setRole(
                UserRole.BLOOD_BANK
        );

        user.setEnabled(true);


        User savedUser =
                userRepository.save(user);


        // ======================================================
        // MAP REQUEST → ENTITY
        // ======================================================

        BloodBank bloodBank =
                bloodBankMapper.toEntity(request);


        // ======================================================
        // CONNECT USER
        // ======================================================

        bloodBank.setUser(savedUser);


        // ======================================================
        // DEFAULT STATUS
        // ======================================================

        bloodBank.setActive(true);

        bloodBank.setBloodBankStatus(
                BloodBankStatus.ACTIVE
        );

        bloodBank.setVerificationStatus(
                HospitalVerificationStatus.PENDING
        );


        // ======================================================
        // SAVE BLOOD BANK
        // ======================================================

        BloodBank savedBloodBank =
                bloodBankRepository.save(
                        bloodBank
                );


        // ======================================================
        // RESPONSE
        // ======================================================

        return bloodBankMapper.toRegisterResponse(
                savedBloodBank,
                "Blood Bank registered successfully."
        );
    }


    // ==========================================================
    // GET ALL ACTIVE BLOOD BANKS
    // ==========================================================

    public List<BloodBank> getAllBloodBanks() {

        return bloodBankRepository.findByActive(true);
    }


    // ==========================================================
    // GET BLOOD BANK BY ID
    // ==========================================================

    public BloodBank getBloodBankById(Long id) {

        validateId(id);

        return bloodBankRepository
                .findByIdAndActive(id, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Blood Bank not found with ID: " + id
                        )
                );
    }


    // ==========================================================
    // GET BLOOD BANK BY EMAIL
    // ==========================================================

    public BloodBank getBloodBankByEmail(String email) {

        validateEmail(email);

        return bloodBankRepository
                .findByEmailAndActive(email, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Blood Bank not found with email: "
                                        + email
                        )
                );
    }


    // ==========================================================
    // GET BLOOD BANK BY USER
    // ==========================================================

    public BloodBank getBloodBankByUser(User user) {

        if (user == null) {

            throw new IllegalArgumentException(
                    "User cannot be null."
            );
        }

        return bloodBankRepository
                .findByUser(user)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Blood Bank profile not found for the user."
                        )
                );
    }


    // ==========================================================
    // GET BLOOD BANK BY USER ID
    // ==========================================================

    public BloodBank getBloodBankByUserId(Long userId) {

        validateId(userId);

        return bloodBankRepository
                .findByUser_Id(userId)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Blood Bank profile not found for user ID: "
                                        + userId
                        )
                );
    }


    // ==========================================================
    // GET BLOOD BANK BY USER EMAIL
    // ==========================================================

    public BloodBank getBloodBankByUserEmail(String email) {

        validateEmail(email);

        return bloodBankRepository
                .findByUser_EmailAndActive(email, true)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Active Blood Bank profile not found for email: "
                                        + email
                        )
                );
    }


    // ==========================================================
    // GET MY PROFILE
    // ==========================================================

    public BloodBankProfileResponse getMyProfile(
            String email) {

        BloodBank bloodBank =
                getBloodBankByEmail(email);

        return bloodBankMapper.toProfileResponse(
                bloodBank
        );
    }


    // ==========================================================
    // GET PROFILE BY ID
    // ==========================================================

    public BloodBankProfileResponse getProfileById(
            Long id) {

        BloodBank bloodBank =
                getBloodBankById(id);

        return bloodBankMapper.toProfileResponse(
                bloodBank
        );
    }


    // ==========================================================
    // UPDATE BLOOD BANK
    // ==========================================================

    @Transactional
    public BloodBankProfileResponse updateBloodBank(
            Long id,
            UpdateBloodBankRequest request) {

        if (request == null) {

            throw new IllegalArgumentException(
                    "Update request cannot be null."
            );
        }


        BloodBank existing =
                getBloodBankById(id);


        // ======================================================
        // EMAIL DUPLICATE CHECK
        // ======================================================

        if (request.getEmail() != null &&
                !request.getEmail()
                        .equals(existing.getEmail()) &&
                bloodBankRepository
                        .existsByEmailAndIdNot(
                                request.getEmail(),
                                id
                        )) {

            throw new DuplicateResourceException(
                    "Blood Bank with this email already exists."
            );
        }


        // ======================================================
        // PHONE DUPLICATE CHECK
        // ======================================================

        if (request.getPhoneNumber() != null &&
                !request.getPhoneNumber()
                        .equals(existing.getPhoneNumber()) &&
                bloodBankRepository
                        .existsByPhoneNumberAndIdNot(
                                request.getPhoneNumber(),
                                id
                        )) {

            throw new DuplicateResourceException(
                    "Blood Bank with this phone number already exists."
            );
        }


        // ======================================================
        // REGISTRATION NUMBER DUPLICATE CHECK
        // ======================================================

        if (request.getRegistrationNumber() != null &&
                !request.getRegistrationNumber()
                        .trim()
                        .isEmpty() &&
                !request.getRegistrationNumber()
                        .equals(existing.getRegistrationNumber()) &&
                bloodBankRepository
                        .existsByRegistrationNumberAndIdNot(
                                request.getRegistrationNumber(),
                                id
                        )) {

            throw new DuplicateResourceException(
                    "Blood Bank with this registration number already exists."
            );
        }


        // ======================================================
        // LICENSE NUMBER DUPLICATE CHECK
        // ======================================================

        if (request.getLicenseNumber() != null &&
                !request.getLicenseNumber()
                        .equals(existing.getLicenseNumber()) &&
                bloodBankRepository
                        .existsByLicenseNumberAndIdNot(
                                request.getLicenseNumber(),
                                id
                        )) {

            throw new DuplicateResourceException(
                    "Blood Bank with this license number already exists."
            );
        }


        // ======================================================
        // UPDATE ENTITY
        // ======================================================

        bloodBankMapper.updateEntity(
                request,
                existing
        );


        // ======================================================
        // SAVE
        // ======================================================

        BloodBank saved =
                bloodBankRepository.save(existing);


        // ======================================================
        // RESPONSE
        // ======================================================

        return bloodBankMapper.toProfileResponse(saved);
    }


    // ==========================================================
    // UPDATE MY PROFILE
    // ==========================================================

    @Transactional
    public BloodBankProfileResponse updateMyProfile(
            String email,
            UpdateBloodBankRequest request) {

        BloodBank bloodBank =
                getBloodBankByEmail(email);

        return updateBloodBank(
                bloodBank.getId(),
                request
        );
    }


    // ==========================================================
    // GET DASHBOARD
    // ==========================================================

    public BloodBankDashboardResponse getDashboard(
            String email) {

        BloodBank bloodBank =
                getBloodBankByEmail(email);

        return bloodBankMapper.toDashboardResponse(
                bloodBank
        );
    }


    // ==========================================================
    // SOFT DELETE
    // ==========================================================

    @Transactional
    public void deleteBloodBank(Long id) {

        BloodBank bloodBank =
                getBloodBankById(id);

        bloodBank.setActive(false);

        bloodBankRepository.save(bloodBank);
    }


    // ==========================================================
    // VERIFY BLOOD BANK
    // ==========================================================

    @Transactional
    public BloodBank verifyBloodBank(Long id) {

        BloodBank bloodBank =
                getBloodBankById(id);

        bloodBank.setVerificationStatus(
                HospitalVerificationStatus.VERIFIED
        );

        return bloodBankRepository.save(bloodBank);
    }


    // ==========================================================
    // REJECT BLOOD BANK
    // ==========================================================

    @Transactional
    public BloodBank rejectBloodBank(Long id) {

        BloodBank bloodBank =
                getBloodBankById(id);

        bloodBank.setVerificationStatus(
                HospitalVerificationStatus.REJECTED
        );

        return bloodBankRepository.save(bloodBank);
    }


    // ==========================================================
    // UPDATE BLOOD BANK STATUS
    // ==========================================================

    @Transactional
    public BloodBank updateBloodBankStatus(
            Long id,
            BloodBankStatus status) {

        validateId(id);

        if (status == null) {

            throw new IllegalArgumentException(
                    "Blood Bank status cannot be null."
            );
        }

        BloodBank bloodBank =
                getBloodBankById(id);

        bloodBank.setBloodBankStatus(status);

        return bloodBankRepository.save(bloodBank);
    }


    // ==========================================================
    // UPDATE ACTIVE STATUS
    // ==========================================================

    @Transactional
    public BloodBank updateActiveStatus(
            Long id,
            Boolean active) {

        validateId(id);

        if (active == null) {

            throw new IllegalArgumentException(
                    "Active status cannot be null."
            );
        }

        BloodBank bloodBank =
                bloodBankRepository
                        .findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Blood Bank not found with ID: "
                                                + id
                                )
                        );

        bloodBank.setActive(active);

        return bloodBankRepository.save(bloodBank);
    }


    // ==========================================================
    // SEARCH BY NAME
    // ==========================================================

    public List<BloodBank> getBloodBanksByName(
            String name) {

        validateText(name, "Blood Bank name");

        return bloodBankRepository
                .findByBloodBankNameAndActive(
                        name,
                        true
                );
    }


    // ==========================================================
    // SEARCH BY TYPE
    // ==========================================================

    public List<BloodBank> getBloodBanksByType(
            BloodBankType type) {

        if (type == null) {

            throw new IllegalArgumentException(
                    "Blood Bank type cannot be null."
            );
        }

        return bloodBankRepository
                .findByBloodBankTypeAndActive(
                        type,
                        true
                );
    }


    // ==========================================================
    // SEARCH BY HOSPITAL
    // ==========================================================

    public List<BloodBank> getBloodBanksByHospital(
            Hospital hospital) {

        if (hospital == null) {

            throw new IllegalArgumentException(
                    "Hospital cannot be null."
            );
        }

        return bloodBankRepository
                .findByHospitalAndActive(
                        hospital,
                        true
                );
    }


    // ==========================================================
    // SEARCH BY HOSPITAL ID
    // ==========================================================

    public List<BloodBank> getBloodBanksByHospitalId(
            Long hospitalId) {

        validateId(hospitalId);

        return bloodBankRepository
                .findByHospital_IdAndActive(
                        hospitalId,
                        true
                );
    }


    // ==========================================================
    // SEARCH BY CITY
    // ==========================================================

    public List<BloodBank> getBloodBanksByCity(
            String city) {

        validateText(city, "City");

        return bloodBankRepository
                .findByCityAndActive(
                        city,
                        true
                );
    }


    // ==========================================================
    // SEARCH BY DISTRICT
    // ==========================================================

    public List<BloodBank> getBloodBanksByDistrict(
            String district) {

        validateText(district, "District");

        return bloodBankRepository
                .findByDistrictAndActive(
                        district,
                        true
                );
    }


    // ==========================================================
    // SEARCH BY STATE
    // ==========================================================

    public List<BloodBank> getBloodBanksByState(
            String state) {

        validateText(state, "State");

        return bloodBankRepository
                .findByStateAndActive(
                        state,
                        true
                );
    }


    // ==========================================================
    // SEARCH BY PINCODE
    // ==========================================================

    public List<BloodBank> getBloodBanksByPincode(
            String pincode) {

        validateText(pincode, "Pincode");

        return bloodBankRepository
                .findByPincodeAndActive(
                        pincode,
                        true
                );
    }


    // ==========================================================
    // SEARCH BY REGISTRATION NUMBER
    // ==========================================================

    public BloodBank getBloodBankByRegistrationNumber(
            String registrationNumber) {

        validateText(
                registrationNumber,
                "Registration number"
        );

        return bloodBankRepository
                .findByRegistrationNumberAndActive(
                        registrationNumber,
                        true
                )
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Blood Bank not found with registration number: "
                                        + registrationNumber
                        )
                );
    }


    // ==========================================================
    // SEARCH BY LICENSE NUMBER
    // ==========================================================

    public BloodBank getBloodBankByLicenseNumber(
            String licenseNumber) {

        validateText(
                licenseNumber,
                "License number"
        );

        return bloodBankRepository
                .findByLicenseNumberAndActive(
                        licenseNumber,
                        true
                )
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Blood Bank not found with license number: "
                                        + licenseNumber
                        )
                );
    }


    // ==========================================================
    // COMPONENT SEPARATION FACILITY
    // ==========================================================

    public List<BloodBank> getComponentSeparationBanks() {

        return bloodBankRepository
                .findByComponentSeparationAvailableAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // EMERGENCY SERVICE FACILITY
    // ==========================================================

    public List<BloodBank> getEmergencyServiceBanks() {

        return bloodBankRepository
                .findByEmergencyServiceAvailableAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // STORAGE FACILITY
    // ==========================================================

    public List<BloodBank> getStorageFacilityBanks() {

        return bloodBankRepository
                .findByStorageFacilityAvailableAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // 24x7 BLOOD BANKS
    // ==========================================================

    public List<BloodBank> get24x7BloodBanks() {

        return bloodBankRepository
                .findByIs24x7AvailableAndActive(
                        true,
                        true
                );
    }


    // ==========================================================
    // EMERGENCY LEVEL
    // ==========================================================

    public List<BloodBank> getBloodBanksByEmergencyLevel(
            Integer emergencyLevel) {

        validateEmergencyLevel(emergencyLevel);

        return bloodBankRepository
                .findByEmergencyLevelAndActive(
                        emergencyLevel,
                        true
                );
    }


    // ==========================================================
    // VERIFICATION STATUS
    // ==========================================================

    public List<BloodBank> getBloodBanksByVerificationStatus(
            HospitalVerificationStatus status) {

        if (status == null) {

            throw new IllegalArgumentException(
                    "Verification status cannot be null."
            );
        }

        return bloodBankRepository
                .findByVerificationStatusAndActive(
                        status,
                        true
                );
    }


    // ==========================================================
    // BLOOD BANK STATUS
    // ==========================================================

    public List<BloodBank> getBloodBanksByStatus(
            BloodBankStatus status) {

        if (status == null) {

            throw new IllegalArgumentException(
                    "Blood Bank status cannot be null."
            );
        }

        return bloodBankRepository
                .findByBloodBankStatusAndActive(
                        status,
                        true
                );
    }


    // ==========================================================
    // VERIFIED + ACTIVE BLOOD BANKS
    // ==========================================================

    public List<BloodBank> getVerifiedActiveBloodBanks() {

        return bloodBankRepository
                .findByActiveAndVerificationStatus(
                        true,
                        HospitalVerificationStatus.VERIFIED
                );
    }


    // ==========================================================
    // ACTIVE + STATUS
    // ==========================================================

    public List<BloodBank> getActiveBloodBanksByStatus(
            BloodBankStatus status) {

        if (status == null) {

            throw new IllegalArgumentException(
                    "Blood Bank status cannot be null."
            );
        }

        return bloodBankRepository
                .findByActiveAndBloodBankStatus(
                        true,
                        status
                );
    }


    // ==========================================================
    // AVAILABLE STORAGE CAPACITY
    // ==========================================================

    public List<BloodBank>
    getBloodBanksWithAvailableCapacity(
            Integer minimumCapacity) {

        validateCapacity(minimumCapacity);

        return bloodBankRepository
                .findByAvailableStorageCapacityGreaterThanAndActive(
                        minimumCapacity,
                        true
                );
    }


    // ==========================================================
    // TOTAL STORAGE CAPACITY
    // ==========================================================

    public List<BloodBank>
    getBloodBanksWithStorageCapacity(
            Integer minimumCapacity) {

        validateCapacity(minimumCapacity);

        return bloodBankRepository
                .findByTotalStorageCapacityGreaterThanAndActive(
                        minimumCapacity,
                        true
                );
    }


    // ==========================================================
    // DASHBOARD COUNT - TOTAL
    // ==========================================================

    public long getTotalBloodBanks() {

        return bloodBankRepository.count();
    }


    // ==========================================================
    // DASHBOARD COUNT - ACTIVE
    // ==========================================================

    public long getActiveBloodBanks() {

        return bloodBankRepository.countByActive(true);
    }


    // ==========================================================
    // DASHBOARD COUNT - VERIFIED
    // ==========================================================

    public long getVerifiedBloodBanks() {

        return bloodBankRepository
                .countByVerificationStatus(
                        HospitalVerificationStatus.VERIFIED
                );
    }


    // ==========================================================
    // DASHBOARD COUNT - TYPE
    // ==========================================================

    public long getBloodBanksByTypeCount(
            BloodBankType type) {

        if (type == null) {

            throw new IllegalArgumentException(
                    "Blood Bank type cannot be null."
            );
        }

        return bloodBankRepository
                .countByBloodBankType(type);
    }


    // ==========================================================
    // DASHBOARD COUNT - CITY
    // ==========================================================

    public long getBloodBanksByCityCount(
            String city) {

        validateText(city, "City");

        return bloodBankRepository.countByCity(city);
    }


    // ==========================================================
    // DASHBOARD COUNT - DISTRICT
    // ==========================================================

    public long getBloodBanksByDistrictCount(
            String district) {

        validateText(district, "District");

        return bloodBankRepository.countByDistrict(district);
    }


    // ==========================================================
    // DASHBOARD COUNT - STATE
    // ==========================================================

    public long getBloodBanksByStateCount(
            String state) {

        validateText(state, "State");

        return bloodBankRepository.countByState(state);
    }


    // ==========================================================
    // COMPONENT SEPARATION COUNT
    // ==========================================================

    public long getComponentSeparationCount() {

        return bloodBankRepository
                .countByComponentSeparationAvailable(true);
    }


    // ==========================================================
    // EMERGENCY SERVICE COUNT
    // ==========================================================

    public long getEmergencyServiceCount() {

        return bloodBankRepository
                .countByEmergencyServiceAvailable(true);
    }


    // ==========================================================
    // STORAGE FACILITY COUNT
    // ==========================================================

    public long getStorageFacilityCount() {

        return bloodBankRepository
                .countByStorageFacilityAvailable(true);
    }


    // ==========================================================
    // 24x7 COUNT
    // ==========================================================

    public long get24x7BloodBankCount() {

        return bloodBankRepository
                .countByIs24x7Available(true);
    }


    // ==========================================================
    // EMERGENCY LEVEL COUNT
    // ==========================================================

    public long getBloodBanksByEmergencyLevelCount(
            Integer emergencyLevel) {

        validateEmergencyLevel(emergencyLevel);

        return bloodBankRepository
                .countByEmergencyLevel(
                        emergencyLevel
                );
    }


    // ==========================================================
    // VALIDATION METHODS
    // ==========================================================

    private void validateId(Long id) {

        if (id == null || id <= 0) {

            throw new IllegalArgumentException(
                    "Blood Bank ID must be positive."
            );
        }
    }


    private void validateEmail(String email) {

        if (email == null ||
                email.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "Email cannot be empty."
            );
        }
    }


    private void validateText(
            String value,
            String fieldName) {

        if (value == null ||
                value.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    fieldName + " cannot be empty."
            );
        }
    }


    private void validateCapacity(
            Integer capacity) {

        if (capacity == null ||
                capacity < 0) {

            throw new IllegalArgumentException(
                    "Minimum capacity cannot be negative."
            );
        }
    }


    private void validateEmergencyLevel(
            Integer emergencyLevel) {

        if (emergencyLevel == null ||
                emergencyLevel < 1 ||
                emergencyLevel > 5) {

            throw new IllegalArgumentException(
                    "Emergency level must be between 1 and 5."
            );
        }
    }
}