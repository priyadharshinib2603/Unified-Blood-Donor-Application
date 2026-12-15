package com.smartblood.backend.repository.hospital;

import com.smartblood.backend.entity.hospital.Hospital;
import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface HospitalRepository
        extends JpaRepository<Hospital, Long> {

    // ==========================================
    // Find by ID
    // ==========================================

    Optional<Hospital> findByIdAndActive(
            Long id,
            Boolean active
    );


    // ==========================================
    // Find Hospital by User Email
    // ==========================================
    //
    // Used for authenticated hospital operations.
    // The logged-in user's email is obtained from
    // the JWT and used to locate the linked hospital.
    // ==========================================

    Optional<Hospital> findByUser_Email(
            String email
    );

    Optional<Hospital> findByUser_EmailAndActive(
            String email,
            Boolean active
    );


    // ==========================================
    // Email
    // ==========================================

    Optional<Hospital> findByEmail(
            String email
    );

    Optional<Hospital> findByEmailAndActive(
            String email,
            Boolean active
    );


    // ==========================================
    // Phone Number
    // ==========================================

    Optional<Hospital> findByPhoneNumber(
            String phoneNumber
    );

    Optional<Hospital> findByPhoneNumberAndActive(
            String phoneNumber,
            Boolean active
    );


    // ==========================================
    // Hospital Name
    // ==========================================

    List<Hospital> findByHospitalNameAndActive(
            String hospitalName,
            Boolean active
    );


    // ==========================================
    // Hospital Type
    // ==========================================

    List<Hospital> findByHospitalTypeAndActive(
            HospitalType hospitalType,
            Boolean active
    );


    // ==========================================
    // Location
    // ==========================================

    List<Hospital> findByCityAndActive(
            String city,
            Boolean active
    );

    List<Hospital> findByDistrictAndActive(
            String district,
            Boolean active
    );

    List<Hospital> findByStateAndActive(
            String state,
            Boolean active
    );


    // ==========================================
    // Hospital Facilities
    // ==========================================

    List<Hospital> findByTraumaCenterAndActive(
            Boolean traumaCenter,
            Boolean active
    );

    List<Hospital> findByIcuAvailableAndActive(
            Boolean icuAvailable,
            Boolean active
    );

    List<Hospital> findByOrganDonationCenterAndActive(
            Boolean organDonationCenter,
            Boolean active
    );

    List<Hospital> findByAcceptsEmergencyRequestsAndActive(
            Boolean acceptsEmergencyRequests,
            Boolean active
    );

    List<Hospital> findByIs24x7AvailableAndActive(
            Boolean is24x7Available,
            Boolean active
    );


    // ==========================================
    // Status
    // ==========================================

    List<Hospital> findByHospitalStatusAndActive(
            HospitalStatus hospitalStatus,
            Boolean active
    );

    List<Hospital> findByVerificationStatusAndActive(
            HospitalVerificationStatus verificationStatus,
            Boolean active
    );

    List<Hospital> findByActive(
            Boolean active
    );


    // ==========================================
    // Dashboard Statistics
    // ==========================================

    long countByActive(
            Boolean active
    );

    long countByHospitalStatus(
            HospitalStatus hospitalStatus
    );

    long countByVerificationStatus(
            HospitalVerificationStatus verificationStatus
    );

    long countByHospitalType(
            HospitalType hospitalType
    );

    long countByDistrict(
            String district
    );

    long countByState(
            String state
    );

    long countByCity(
            String city
    );
}