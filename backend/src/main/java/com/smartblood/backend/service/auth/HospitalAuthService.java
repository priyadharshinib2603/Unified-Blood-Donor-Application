package com.smartblood.backend.service.auth;

import com.smartblood.backend.dto.hospital.request.HospitalRegisterRequest;
import com.smartblood.backend.dto.hospital.response.HospitalRegisterResponse;
import com.smartblood.backend.entity.User;
import com.smartblood.backend.entity.hospital.Hospital;
import com.smartblood.backend.enums.common.UserRole;
import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import com.smartblood.backend.exception.DuplicateResourceException;
import com.smartblood.backend.repository.UserRepository;
import com.smartblood.backend.repository.hospital.HospitalRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class HospitalAuthService {

    private final UserRepository userRepository;
    private final HospitalRepository hospitalRepository;
    private final PasswordEncoder passwordEncoder;


    // ==========================================
    // Hospital Registration
    // ==========================================

    @Transactional
    public HospitalRegisterResponse registerHospital(
            HospitalRegisterRequest request) {

        // ==========================================
        // Check Duplicate Email
        // ==========================================

        if (userRepository.existsByEmail(request.getEmail())) {

            throw new DuplicateResourceException(
                    "Email is already registered."
            );
        }


        // ==========================================
        // Check Duplicate Phone Number
        // ==========================================

        if (hospitalRepository.findByPhoneNumber(
                request.getPhoneNumber()).isPresent()) {

            throw new DuplicateResourceException(
                    "Phone number is already registered."
            );
        }


        // ==========================================
        // Password Validation
        // ==========================================

        if (!request.getPassword().equals(
                request.getConfirmPassword())) {

            throw new IllegalArgumentException(
                    "Passwords do not match."
            );
        }


        // ==========================================
        // Create User Account
        // ==========================================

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
                UserRole.HOSPITAL
        );

        user.setEnabled(true);

        user = userRepository.save(user);


        // ==========================================
        // Create Hospital
        // ==========================================

        Hospital hospital = new Hospital();


        // ==========================================
        // Link Hospital With User
        // ==========================================

        hospital.setUser(user);


        // ==========================================
        // Basic Hospital Information
        // ==========================================

        hospital.setHospitalName(
                request.getHospitalName()
        );

        hospital.setHospitalType(
                request.getHospitalType()
        );

        hospital.setLicenseNumber(
                request.getLicenseNumber()
        );


        // ==========================================
        // Contact Information
        // ==========================================

        hospital.setEmail(
                request.getEmail()
        );

        hospital.setPhoneNumber(
                request.getPhoneNumber()
        );

        hospital.setEmergencyContact(
                request.getEmergencyContact()
        );


        // ==========================================
        // Address Information
        // ==========================================

        hospital.setAddress(
                request.getAddress()
        );

        hospital.setDistrict(
                request.getDistrict()
        );

        hospital.setCity(
                request.getCity()
        );

        hospital.setState(
                request.getState()
        );

        hospital.setPincode(
                request.getPincode()
        );


        // ==========================================
        // GPS Location Information
        // ==========================================

        hospital.setLatitude(
                request.getLatitude()
        );

        hospital.setLongitude(
                request.getLongitude()
        );


        // ==========================================
        // Hospital Facilities
        // ==========================================

        hospital.setTraumaCenter(
                request.getTraumaCenter()
        );

        hospital.setIcuAvailable(
                request.getIcuAvailable()
        );

        hospital.setOrganDonationCenter(
                request.getOrganDonationCenter()
        );

        hospital.setAcceptsEmergencyRequests(
                request.getAcceptsEmergencyRequests()
        );

        hospital.setIs24x7Available(
                request.getIs24x7Available()
        );


        // ==========================================
        // Capacity Information
        // ==========================================

        hospital.setTotalBeds(
                request.getTotalBeds()
        );

        hospital.setIcuBeds(
                request.getIcuBeds()
        );


        // ==========================================
        // Initial Hospital Status
        // ==========================================

        hospital.setHospitalStatus(
                HospitalStatus.ACTIVE
        );

        hospital.setVerificationStatus(
                HospitalVerificationStatus.PENDING
        );

        hospital.setActive(true);


        // ==========================================
        // Initial Dashboard Statistics
        // ==========================================

        hospital.setTotalBloodRequests(0);

        hospital.setSuccessfulMatches(0);

        hospital.setAverageResponseTimeMinutes(0.0);

        hospital.setAiPriorityScore(0.0);

        hospital.setHospitalRating(0.0);


        // ==========================================
        // Save Hospital
        // ==========================================

        hospital = hospitalRepository.save(hospital);


        // ==========================================
        // Return Registration Response
        // ==========================================

        return new HospitalRegisterResponse(
                hospital.getId(),
                hospital.getHospitalName(),
                hospital.getHospitalType(),
                hospital.getEmail(),
                hospital.getPhoneNumber(),
                hospital.getCity(),
                hospital.getDistrict(),
                hospital.getState(),
                hospital.getHospitalStatus(),
                hospital.getVerificationStatus(),
                "Hospital registered successfully."
        );
    }
}