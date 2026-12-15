package com.smartblood.backend.service.hospital;

import com.smartblood.backend.dto.hospital.request.HospitalRegisterRequest;
import com.smartblood.backend.dto.hospital.request.UpdateHospitalRequest;

import com.smartblood.backend.dto.hospital.response.HospitalDashboardResponse;
import com.smartblood.backend.dto.hospital.response.HospitalProfileResponse;
import com.smartblood.backend.dto.hospital.response.HospitalRegisterResponse;
import com.smartblood.backend.dto.hospital.response.HospitalStatisticsResponse;

import com.smartblood.backend.entity.hospital.Hospital;

import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import com.smartblood.backend.exception.DuplicateResourceException;
import com.smartblood.backend.exception.ResourceNotFoundException;

import com.smartblood.backend.mapper.hospital.HospitalMapper;
import com.smartblood.backend.repository.hospital.HospitalRepository;

import jakarta.transaction.Transactional;

import lombok.RequiredArgsConstructor;

import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;


@Service
@RequiredArgsConstructor
public class HospitalService {

    private final HospitalRepository hospitalRepository;

    private final HospitalMapper hospitalMapper;


    // ==========================================
    // Register Hospital
    // ==========================================

    @Transactional
    public HospitalRegisterResponse registerHospital(
            HospitalRegisterRequest request) {

        // ==========================================
        // Check Duplicate Email
        // ==========================================

        if (hospitalRepository.findByEmail(
                request.getEmail()).isPresent()) {

            throw new DuplicateResourceException(
                    "Hospital with this email already exists."
            );
        }


        // ==========================================
        // Check Duplicate Phone Number
        // ==========================================

        if (hospitalRepository.findByPhoneNumber(
                request.getPhoneNumber()).isPresent()) {

            throw new DuplicateResourceException(
                    "Hospital with this phone number already exists."
            );
        }


        // ==========================================
        // Create Hospital
        // ==========================================

        Hospital hospital =
                hospitalMapper.toHospital(request);


        Hospital savedHospital =
                hospitalRepository.save(hospital);


        // ==========================================
        // Return Registration Response
        // ==========================================

        return hospitalMapper.toRegisterResponse(
                savedHospital
        );
    }


    // ==========================================
    // Get All Active Hospitals
    // ==========================================

    public List<HospitalProfileResponse> getAllHospitals() {

        return hospitalRepository
                .findByActive(true)
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Get Hospital By ID
    // ==========================================

    public HospitalProfileResponse getHospitalById(
            Long id) {

        Hospital hospital =
                hospitalRepository
                        .findByIdAndActive(id, true)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital not found with ID: "
                                                + id
                                )
                        );

        return hospitalMapper.toProfileResponse(
                hospital
        );
    }


    // ==========================================
    // Update Hospital
    // ==========================================

    @Transactional
    public HospitalProfileResponse updateHospital(
            Long id,
            UpdateHospitalRequest request) {

        Hospital existingHospital =
                hospitalRepository
                        .findByIdAndActive(id, true)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital not found with ID: "
                                                + id
                                )
                        );


        // ==========================================
        // Duplicate Email Check
        // ==========================================

        if (!existingHospital.getEmail()
                .equals(request.getEmail())
                &&
                hospitalRepository.findByEmail(
                        request.getEmail()).isPresent()) {

            throw new DuplicateResourceException(
                    "Hospital with this email already exists."
            );
        }


        // ==========================================
        // Duplicate Phone Check
        // ==========================================

        if (!existingHospital.getPhoneNumber()
                .equals(request.getPhoneNumber())
                &&
                hospitalRepository.findByPhoneNumber(
                        request.getPhoneNumber()).isPresent()) {

            throw new DuplicateResourceException(
                    "Hospital with this phone number already exists."
            );
        }


        // ==========================================
        // Update Hospital Details
        // ==========================================

        hospitalMapper.updateHospitalFromRequest(
                request,
                existingHospital
        );


        Hospital updatedHospital =
                hospitalRepository.save(
                        existingHospital
                );


        return hospitalMapper.toProfileResponse(
                updatedHospital
        );
    }


    // ==========================================
    // Soft Delete Hospital
    // ==========================================

    @Transactional
    public void deleteHospital(Long id) {

        Hospital hospital =
                hospitalRepository
                        .findByIdAndActive(id, true)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital not found with ID: "
                                                + id
                                )
                        );

        hospital.setActive(false);

        hospitalRepository.save(hospital);
    }


    // ==========================================
    // Verify Hospital
    // ==========================================

    @Transactional
    public HospitalProfileResponse verifyHospital(
            Long id) {

        Hospital hospital =
                hospitalRepository
                        .findByIdAndActive(id, true)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital not found with ID: "
                                                + id
                                )
                        );

        hospital.setVerificationStatus(
                HospitalVerificationStatus.VERIFIED
        );

        Hospital updatedHospital =
                hospitalRepository.save(hospital);

        return hospitalMapper.toProfileResponse(
                updatedHospital
        );
    }


    // ==========================================
    // Reject Hospital
    // ==========================================

    @Transactional
    public HospitalProfileResponse rejectHospital(
            Long id) {

        Hospital hospital =
                hospitalRepository
                        .findByIdAndActive(id, true)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital not found with ID: "
                                                + id
                                )
                        );

        hospital.setVerificationStatus(
                HospitalVerificationStatus.REJECTED
        );

        Hospital updatedHospital =
                hospitalRepository.save(hospital);

        return hospitalMapper.toProfileResponse(
                updatedHospital
        );
    }


    // ==========================================
    // Update Hospital Status
    // ==========================================

    @Transactional
    public HospitalProfileResponse updateHospitalStatus(
            Long id,
            HospitalStatus hospitalStatus) {

        Hospital hospital =
                hospitalRepository
                        .findByIdAndActive(id, true)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital not found with ID: "
                                                + id
                                )
                        );

        hospital.setHospitalStatus(
                hospitalStatus
        );

        Hospital updatedHospital =
                hospitalRepository.save(hospital);

        return hospitalMapper.toProfileResponse(
                updatedHospital
        );
    }


    // ==========================================
    // Activate / Deactivate Hospital
    // ==========================================

    @Transactional
    public HospitalProfileResponse updateHospitalActiveStatus(
            Long id,
            Boolean active) {

        Hospital hospital =
                hospitalRepository
                        .findById(id)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital not found with ID: "
                                                + id
                                )
                        );

        hospital.setActive(active);

        Hospital updatedHospital =
                hospitalRepository.save(hospital);

        return hospitalMapper.toProfileResponse(
                updatedHospital
        );
    }


    // ==========================================
    // Search by Hospital Name
    // ==========================================

    public List<HospitalProfileResponse> getHospitalsByName(
            String hospitalName) {

        return hospitalRepository
                .findByHospitalNameAndActive(
                        hospitalName,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search by Hospital Type
    // ==========================================

    public List<HospitalProfileResponse> getHospitalsByType(
            HospitalType hospitalType) {

        return hospitalRepository
                .findByHospitalTypeAndActive(
                        hospitalType,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search by City
    // ==========================================

    public List<HospitalProfileResponse> getHospitalsByCity(
            String city) {

        return hospitalRepository
                .findByCityAndActive(
                        city,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search by District
    // ==========================================

    public List<HospitalProfileResponse> getHospitalsByDistrict(
            String district) {

        return hospitalRepository
                .findByDistrictAndActive(
                        district,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search by State
    // ==========================================

    public List<HospitalProfileResponse> getHospitalsByState(
            String state) {

        return hospitalRepository
                .findByStateAndActive(
                        state,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search Trauma Centers
    // ==========================================

    public List<HospitalProfileResponse> getTraumaCenters() {

        return hospitalRepository
                .findByTraumaCenterAndActive(
                        true,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search ICU Hospitals
    // ==========================================

    public List<HospitalProfileResponse> getICUHospitals() {

        return hospitalRepository
                .findByIcuAvailableAndActive(
                        true,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search Organ Donation Centers
    // ==========================================

    public List<HospitalProfileResponse>
    getOrganDonationCenters() {

        return hospitalRepository
                .findByOrganDonationCenterAndActive(
                        true,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search 24x7 Hospitals
    // ==========================================

    public List<HospitalProfileResponse>
    get24x7Hospitals() {

        return hospitalRepository
                .findByIs24x7AvailableAndActive(
                        true,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search by Verification Status
    // ==========================================

    public List<HospitalProfileResponse>
    getHospitalsByVerificationStatus(
            HospitalVerificationStatus verificationStatus) {

        return hospitalRepository
                .findByVerificationStatusAndActive(
                        verificationStatus,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Search by Hospital Status
    // ==========================================

    public List<HospitalProfileResponse>
    getHospitalsByStatus(
            HospitalStatus hospitalStatus) {

        return hospitalRepository
                .findByHospitalStatusAndActive(
                        hospitalStatus,
                        true
                )
                .stream()
                .map(hospitalMapper::toProfileResponse)
                .collect(Collectors.toList());
    }


    // ==========================================
    // Hospital Dashboard
    // ==========================================

    public HospitalDashboardResponse getHospitalDashboard(
            Long id) {

        Hospital hospital =
                hospitalRepository
                        .findByIdAndActive(id, true)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital not found with ID: "
                                                + id
                                )
                        );

        return hospitalMapper.toDashboardResponse(
                hospital
        );
    }


    // ==========================================
    // Dashboard Statistics
    // ==========================================

    public long getTotalHospitals() {

        return hospitalRepository.countByActive(true);
    }


    public long getActiveHospitals() {

        return hospitalRepository.countByActive(true);
    }


    public long getVerifiedHospitals() {

        return hospitalRepository
                .countByVerificationStatus(
                        HospitalVerificationStatus.VERIFIED
                );
    }


    public long getHospitalsByTypeCount(
            HospitalType hospitalType) {

        return hospitalRepository
                .countByHospitalType(
                        hospitalType
                );
    }


    public long getHospitalsByDistrictCount(
            String district) {

        return hospitalRepository
                .countByDistrict(district);
    }


    public long getHospitalsByStateCount(
            String state) {

        return hospitalRepository
                .countByState(state);
    }


    // ==========================================
    // My Hospital Dashboard
    // ==========================================

    public HospitalDashboardResponse getMyHospitalDashboard(
            String email) {

        Hospital hospital =
                hospitalRepository
                        .findByUser_EmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital profile not found."
                                )
                        );

        return hospitalMapper.toDashboardResponse(
                hospital
        );
    }


    // ==========================================
    // My Hospital Profile
    // ==========================================

    public HospitalProfileResponse getMyHospitalProfile(
            String email) {

        Hospital hospital =
                hospitalRepository
                        .findByUser_EmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital profile not found."
                                )
                        );

        return hospitalMapper.toProfileResponse(
                hospital
        );
    }


    // ==========================================
    // My Hospital Statistics
    // ==========================================

    public HospitalStatisticsResponse getMyHospitalStatistics(
            String email) {

        // ==========================================
        // Find Logged-in Hospital
        // ==========================================

        Hospital hospital =
                hospitalRepository
                        .findByUser_EmailAndActive(
                                email,
                                true
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Hospital profile not found."
                                )
                        );


        // ==========================================
        // Create Statistics Response
        // ==========================================

        HospitalStatisticsResponse response =
                new HospitalStatisticsResponse();


        // ==========================================
        // Hospital Information
        // ==========================================

        response.setId(
                hospital.getId()
        );

        response.setHospitalName(
                hospital.getHospitalName()
        );


        // ==========================================
        // Blood Request Statistics
        // ==========================================

        response.setTotalBloodRequests(
                hospital.getTotalBloodRequests()
        );

        response.setSuccessfulMatches(
                hospital.getSuccessfulMatches()
        );


        // ==========================================
        // Response Performance
        // ==========================================

        response.setAverageResponseTimeMinutes(
                hospital.getAverageResponseTimeMinutes()
        );


        // ==========================================
        // AI Statistics
        // ==========================================

        response.setAiPriorityScore(
                hospital.getAiPriorityScore()
        );


        // ==========================================
        // Hospital Rating
        // ==========================================

        response.setHospitalRating(
                hospital.getHospitalRating()
        );


        // ==========================================
        // Hospital Capacity
        // ==========================================

        response.setTotalBeds(
                hospital.getTotalBeds()
        );

        response.setIcuBeds(
                hospital.getIcuBeds()
        );


        // ==========================================
        // Hospital Facilities
        // ==========================================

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


        // ==========================================
        // Hospital Status
        // ==========================================

        response.setHospitalStatus(
                hospital.getHospitalStatus()
        );

        response.setVerificationStatus(
                hospital.getVerificationStatus()
        );


        return response;
    }
}