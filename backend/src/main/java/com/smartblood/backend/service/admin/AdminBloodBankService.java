package com.smartblood.backend.service.admin;

import com.smartblood.backend.dto.admin.request.AdminBloodBankUpdateRequest;
import com.smartblood.backend.dto.admin.response.AdminBloodBankListResponse;
import com.smartblood.backend.dto.admin.response.AdminBloodBankResponse;
import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import com.smartblood.backend.repository.admin.AdminBloodBankRepository;

import lombok.RequiredArgsConstructor;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.smartblood.backend.dto.admin.request.AdminBloodBankActiveRequest;
import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
@Service
@RequiredArgsConstructor
public class AdminBloodBankService {

    private final AdminBloodBankRepository adminBloodBankRepository;


    // ==========================================
    // GET ALL BLOOD BANKS
    // ==========================================

    @Transactional(readOnly = true)
    public AdminBloodBankListResponse getBloodBanks(

            String search,

            BloodBankType bloodBankType,

            BloodBankStatus bloodBankStatus,

            HospitalVerificationStatus verificationStatus,

            Boolean active,

            int page,

            int size
    ) {

        // ==========================================
        // PAGE VALIDATION
        // ==========================================

        if (page < 0) {
            page = 0;
        }

        if (size <= 0) {
            size = 10;
        }

        if (size > 100) {
            size = 100;
        }


        // ==========================================
        // PAGINATION
        // ==========================================

        Pageable pageable =
                PageRequest.of(
                        page,
                        size,
                        Sort.by(
                                Sort.Direction.DESC,
                                "createdAt"
                        )
                );


        // ==========================================
        // SEARCH BLOOD BANKS
        // ==========================================

        Page<BloodBank> bloodBankPage =
                adminBloodBankRepository.searchBloodBanks(
                        search,
                        bloodBankType,
                        bloodBankStatus,
                        verificationStatus,
                        active,
                        pageable
                );


        // ==========================================
        // BUILD RESPONSE
        // ==========================================

        return new AdminBloodBankListResponse(

                bloodBankPage
                        .getContent()
                        .stream()
                        .map(this::mapToResponse)
                        .toList(),

                bloodBankPage.getNumber(),

                bloodBankPage.getTotalPages(),

                bloodBankPage.getTotalElements(),

                bloodBankPage.hasNext(),

                bloodBankPage.hasPrevious()
        );
    }


    // ==========================================
    // GET SINGLE BLOOD BANK
    // ==========================================

    @Transactional(readOnly = true)
    public AdminBloodBankResponse getBloodBank(
            Long bloodBankId
    ) {

        BloodBank bloodBank =
                adminBloodBankRepository
                        .findById(bloodBankId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Blood Bank not found with ID: "
                                                + bloodBankId
                                )
                        );

        return mapToResponse(bloodBank);
    }


    // ==========================================
    // UPDATE BLOOD BANK
    // ==========================================

    @Transactional
    public AdminBloodBankResponse updateBloodBank(

            Long bloodBankId,

            AdminBloodBankUpdateRequest request
    ) {

        BloodBank bloodBank =
                adminBloodBankRepository
                        .findById(bloodBankId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Blood Bank not found with ID: "
                                                + bloodBankId
                                )
                        );


        // ==========================================
        // BASIC INFORMATION
        // ==========================================

        bloodBank.setBloodBankName(
                request.getBloodBankName()
        );

        bloodBank.setBloodBankType(
                request.getBloodBankType()
        );

        bloodBank.setRegistrationNumber(
                request.getRegistrationNumber()
        );

        bloodBank.setLicenseNumber(
                request.getLicenseNumber()
        );


        // ==========================================
        // CONTACT INFORMATION
        // ==========================================

        bloodBank.setEmail(
                request.getEmail()
        );

        bloodBank.setPhoneNumber(
                request.getPhoneNumber()
        );

        bloodBank.setEmergencyContact(
                request.getEmergencyContact()
        );


        // ==========================================
        // ADDRESS INFORMATION
        // ==========================================

        bloodBank.setAddress(
                request.getAddress()
        );

        bloodBank.setDistrict(
                request.getDistrict()
        );

        bloodBank.setCity(
                request.getCity()
        );

        bloodBank.setState(
                request.getState()
        );

        bloodBank.setPincode(
                request.getPincode()
        );


        // ==========================================
        // GPS LOCATION
        // ==========================================

        bloodBank.setLatitude(
                request.getLatitude()
        );

        bloodBank.setLongitude(
                request.getLongitude()
        );


        // ==========================================
        // FACILITIES
        // ==========================================

        if (request.getComponentSeparationAvailable() != null) {

            bloodBank.setComponentSeparationAvailable(
                    request.getComponentSeparationAvailable()
            );
        }

        if (request.getEmergencyServiceAvailable() != null) {

            bloodBank.setEmergencyServiceAvailable(
                    request.getEmergencyServiceAvailable()
            );
        }

        if (request.getStorageFacilityAvailable() != null) {

            bloodBank.setStorageFacilityAvailable(
                    request.getStorageFacilityAvailable()
            );
        }

        if (request.getIs24x7Available() != null) {

            bloodBank.setIs24x7Available(
                    request.getIs24x7Available()
            );
        }

        if (request.getEmergencyLevel() != null) {

            bloodBank.setEmergencyLevel(
                    request.getEmergencyLevel()
            );
        }


        // ==========================================
        // ADMIN STATUS
        // ==========================================

        if (request.getBloodBankStatus() != null) {

            bloodBank.setBloodBankStatus(
                    request.getBloodBankStatus()
            );
        }

        if (request.getVerificationStatus() != null) {

            bloodBank.setVerificationStatus(
                    request.getVerificationStatus()
            );
        }

        if (request.getActive() != null) {

            bloodBank.setActive(
                    request.getActive()
            );
        }


        // ==========================================
        // SAVE
        // ==========================================

        BloodBank updatedBloodBank =
                adminBloodBankRepository.save(
                        bloodBank
                );

        return mapToResponse(updatedBloodBank);
    }


    // ==========================================
    // ACTIVATE / DEACTIVATE
    // ==========================================

    @Transactional
    public AdminBloodBankResponse updateActiveStatus(
            Long bloodBankId,
            AdminBloodBankActiveRequest request
    ) {

        BloodBank bloodBank =
                adminBloodBankRepository
                        .findById(bloodBankId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Blood Bank not found with ID: "
                                                + bloodBankId
                                )
                        );


        bloodBank.setActive(request.getActive());

        // ==========================================
        // SYNCHRONIZE STATUS
        // ==========================================

        if (Boolean.TRUE.equals(request.getActive())) {

            bloodBank.setBloodBankStatus(
                    BloodBankStatus.ACTIVE
            );

        } else {

            /*
             * We intentionally do not introduce
             * a new BloodBankStatus enum value here.
             *
             * The active flag remains the source
             * for account activation/deactivation.
             */
            bloodBank.setBloodBankStatus(
                    BloodBankStatus.INACTIVE
            );
        }


        BloodBank updatedBloodBank =
                adminBloodBankRepository.save(
                        bloodBank
                );

        return mapToResponse(updatedBloodBank);
    }


    // ==========================================
    // ENTITY → RESPONSE
    // ==========================================

    private AdminBloodBankResponse mapToResponse(
            BloodBank bloodBank
    ) {

        AdminBloodBankResponse response =
                new AdminBloodBankResponse();


        // ==========================================
        // PRIMARY INFORMATION
        // ==========================================

        response.setId(
                bloodBank.getId()
        );


        // ==========================================
        // BASIC INFORMATION
        // ==========================================

        response.setBloodBankName(
                bloodBank.getBloodBankName()
        );

        response.setBloodBankType(
                bloodBank.getBloodBankType()
        );

        response.setRegistrationNumber(
                bloodBank.getRegistrationNumber()
        );

        response.setLicenseNumber(
                bloodBank.getLicenseNumber()
        );


        // ==========================================
        // CONTACT INFORMATION
        // ==========================================

        response.setEmail(
                bloodBank.getEmail()
        );

        response.setPhoneNumber(
                bloodBank.getPhoneNumber()
        );

        response.setEmergencyContact(
                bloodBank.getEmergencyContact()
        );


        // ==========================================
        // ADDRESS INFORMATION
        // ==========================================

        response.setAddress(
                bloodBank.getAddress()
        );

        response.setDistrict(
                bloodBank.getDistrict()
        );

        response.setCity(
                bloodBank.getCity()
        );

        response.setState(
                bloodBank.getState()
        );

        response.setPincode(
                bloodBank.getPincode()
        );


        // ==========================================
        // GPS LOCATION
        // ==========================================

        response.setLatitude(
                bloodBank.getLatitude()
        );

        response.setLongitude(
                bloodBank.getLongitude()
        );


        // ==========================================
        // ASSOCIATED HOSPITAL
        // ==========================================

        if (bloodBank.getHospital() != null) {

            response.setHospitalId(
                    bloodBank.getHospital().getId()
            );

            response.setHospitalName(
                    bloodBank.getHospital().getHospitalName()
            );
        }


        // ==========================================
        // FACILITIES
        // ==========================================

        response.setComponentSeparationAvailable(
                bloodBank.getComponentSeparationAvailable()
        );

        response.setEmergencyServiceAvailable(
                bloodBank.getEmergencyServiceAvailable()
        );

        response.setStorageFacilityAvailable(
                bloodBank.getStorageFacilityAvailable()
        );

        response.setIs24x7Available(
                bloodBank.getIs24x7Available()
        );

        response.setEmergencyLevel(
                bloodBank.getEmergencyLevel()
        );


        // ==========================================
        // AI STATISTICS
        // ==========================================

        response.setAiPriorityScore(
                bloodBank.getAiPriorityScore()
        );

        response.setBloodBankRating(
                bloodBank.getBloodBankRating()
        );


        // ==========================================
        // STATUS
        // ==========================================

        response.setBloodBankStatus(
                bloodBank.getBloodBankStatus()
        );

        response.setVerificationStatus(
                bloodBank.getVerificationStatus()
        );

        response.setActive(
                bloodBank.getActive()
        );


        // ==========================================
        // AUDIT INFORMATION
        // ==========================================

        response.setCreatedAt(
                bloodBank.getCreatedAt()
        );

        response.setUpdatedAt(
                bloodBank.getUpdatedAt()
        );


        return response;
    }
}