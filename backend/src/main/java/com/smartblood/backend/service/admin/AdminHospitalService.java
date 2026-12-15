package com.smartblood.backend.service.admin;

import com.smartblood.backend.dto.admin.request.AdminHospitalUpdateRequest;
import com.smartblood.backend.dto.admin.response.AdminHospitalListResponse;
import com.smartblood.backend.dto.admin.response.AdminHospitalResponse;
import com.smartblood.backend.entity.hospital.Hospital;
import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import com.smartblood.backend.repository.admin.AdminHospitalRepository;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class AdminHospitalService {

    private final AdminHospitalRepository adminHospitalRepository;


    // ==========================================
    // GET HOSPITALS
    // ==========================================

    @Transactional(readOnly = true)
    public AdminHospitalListResponse getHospitals(
            String search,
            HospitalType hospitalType,
            HospitalStatus hospitalStatus,
            HospitalVerificationStatus verificationStatus,
            Boolean active,
            int page,
            int size
    ) {

        if (page < 0) {
            page = 0;
        }

        if (size <= 0) {
            size = 10;
        }

        if (size > 100) {
            size = 100;
        }

        Pageable pageable =
                PageRequest.of(
                        page,
                        size,
                        Sort.by(
                                Sort.Direction.DESC,
                                "createdAt"
                        )
                );

        Page<Hospital> hospitalPage =
                adminHospitalRepository.searchHospitals(
                        search,
                        hospitalType,
                        hospitalStatus,
                        verificationStatus,
                        active,
                        pageable
                );

        return new AdminHospitalListResponse(
                hospitalPage
                        .getContent()
                        .stream()
                        .map(this::mapToResponse)
                        .toList(),

                hospitalPage.getNumber(),

                hospitalPage.getTotalPages(),

                hospitalPage.getTotalElements(),

                hospitalPage.hasNext(),

                hospitalPage.hasPrevious()
        );
    }


    // ==========================================
    // GET SINGLE HOSPITAL
    // ==========================================

    @Transactional(readOnly = true)
    public AdminHospitalResponse getHospital(
            Long hospitalId
    ) {

        Hospital hospital =
                adminHospitalRepository
                        .findById(hospitalId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Hospital not found with ID: "
                                                + hospitalId
                                )
                        );

        return mapToResponse(hospital);
    }


    // ==========================================
    // UPDATE HOSPITAL
    // ==========================================

    @Transactional
    public AdminHospitalResponse updateHospital(
            Long hospitalId,
            AdminHospitalUpdateRequest request
    ) {

        Hospital hospital =
                adminHospitalRepository
                        .findById(hospitalId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Hospital not found with ID: "
                                                + hospitalId
                                )
                        );


        // ==========================================
        // Basic Information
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
        // GPS Location
        // ==========================================

        hospital.setLatitude(
                request.getLatitude()
        );

        hospital.setLongitude(
                request.getLongitude()
        );


        // ==========================================
        // Facilities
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
        // Capacity
        // ==========================================

        hospital.setTotalBeds(
                request.getTotalBeds()
        );

        hospital.setIcuBeds(
                request.getIcuBeds()
        );


        // ==========================================
        // Admin Status
        // ==========================================

        if (request.getHospitalStatus() != null) {
            hospital.setHospitalStatus(
                    request.getHospitalStatus()
            );
        }

        if (request.getVerificationStatus() != null) {
            hospital.setVerificationStatus(
                    request.getVerificationStatus()
            );
        }

        if (request.getActive() != null) {
            hospital.setActive(
                    request.getActive()
            );
        }


        Hospital updatedHospital =
                adminHospitalRepository.save(hospital);

        return mapToResponse(updatedHospital);
    }


    // ==========================================
    // ACTIVATE / DEACTIVATE HOSPITAL
    // ==========================================

    @Transactional
    public AdminHospitalResponse updateActiveStatus(
            Long hospitalId,
            Boolean active
    ) {

        Hospital hospital =
                adminHospitalRepository
                        .findById(hospitalId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Hospital not found with ID: "
                                                + hospitalId
                                )
                        );

        hospital.setActive(active);

        if (Boolean.TRUE.equals(active)) {

            hospital.setHospitalStatus(
                    HospitalStatus.ACTIVE
            );

        } else {

            hospital.setHospitalStatus(
                    HospitalStatus.INACTIVE
            );
        }

        Hospital updatedHospital =
                adminHospitalRepository.save(hospital);

        return mapToResponse(updatedHospital);
    }


    // ==========================================
    // ENTITY → RESPONSE
    // ==========================================

    private AdminHospitalResponse mapToResponse(
            Hospital hospital
    ) {

        AdminHospitalResponse response =
                new AdminHospitalResponse();

        response.setId(
                hospital.getId()
        );

        response.setHospitalName(
                hospital.getHospitalName()
        );

        response.setHospitalType(
                hospital.getHospitalType()
        );

        /*
         * registrationNumber is not currently
         * present in the Hospital entity.
         *
         * Therefore it is intentionally not mapped.
         */

        response.setLicenseNumber(
                hospital.getLicenseNumber()
        );

        response.setEmail(
                hospital.getEmail()
        );

        response.setPhoneNumber(
                hospital.getPhoneNumber()
        );

        response.setEmergencyContact(
                hospital.getEmergencyContact()
        );

        response.setAddress(
                hospital.getAddress()
        );

        response.setDistrict(
                hospital.getDistrict()
        );

        response.setCity(
                hospital.getCity()
        );

        response.setState(
                hospital.getState()
        );

        response.setPincode(
                hospital.getPincode()
        );

        response.setBloodBankAvailable(
                null
        );

        response.setEmergencyAvailable(
                null
        );

        response.setTraumaCenter(
                hospital.getTraumaCenter()
        );

        response.setIcuAvailable(
                hospital.getIcuAvailable()
        );

        response.setOrganDonationCenter(
                hospital.getOrganDonationCenter()
        );

        response.setAcceptsEmergencyRequests(
                hospital.getAcceptsEmergencyRequests()
        );

        response.setIs24x7Available(
                hospital.getIs24x7Available()
        );

        response.setTotalBeds(
                hospital.getTotalBeds()
        );

        response.setIcuBeds(
                hospital.getIcuBeds()
        );

        response.setTotalBloodRequests(
                hospital.getTotalBloodRequests()
        );

        response.setSuccessfulMatches(
                hospital.getSuccessfulMatches()
        );

        response.setAverageResponseTimeMinutes(
                hospital.getAverageResponseTimeMinutes()
        );

        response.setAiPriorityScore(
                hospital.getAiPriorityScore()
        );

        response.setHospitalRating(
                hospital.getHospitalRating()
        );

        response.setHospitalStatus(
                hospital.getHospitalStatus()
        );

        response.setVerificationStatus(
                hospital.getVerificationStatus()
        );

        response.setActive(
                hospital.getActive()
        );

        response.setCreatedAt(
                hospital.getCreatedAt()
        );

        response.setUpdatedAt(
                hospital.getUpdatedAt()
        );

        return response;
    }
}