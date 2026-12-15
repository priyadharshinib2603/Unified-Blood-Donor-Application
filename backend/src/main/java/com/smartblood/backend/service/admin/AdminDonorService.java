package com.smartblood.backend.service.admin;

import com.smartblood.backend.dto.admin.request.AdminDonorAccountStatusRequest;
import com.smartblood.backend.dto.admin.request.AdminDonorActiveRequest;
import com.smartblood.backend.dto.admin.request.AdminDonorAiRequest;
import com.smartblood.backend.dto.admin.request.AdminDonorUpdateRequest;
import com.smartblood.backend.dto.admin.response.AdminDonorListResponse;
import com.smartblood.backend.dto.admin.response.AdminDonorResponse;
import com.smartblood.backend.entity.User;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.exception.ResourceNotFoundException;
import com.smartblood.backend.repository.UserRepository;
import com.smartblood.backend.repository.donor.DonorRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Transactional
public class AdminDonorService {

    // ==========================================
    // REPOSITORIES
    // ==========================================

    private final DonorRepository donorRepository;

    private final UserRepository userRepository;


    // ==========================================
    // GET ALL / SEARCH / FILTER DONORS
    // ==========================================

    @Transactional(readOnly = true)
    public AdminDonorListResponse getDonors(
            String search,
            BloodGroup bloodGroup,
            Boolean eligible,
            Boolean available,
            Boolean active,
            int page,
            int size
    ) {

        // --------------------------------------
        // Safety for pagination values
        // --------------------------------------

        if (page < 0) {
            page = 0;
        }

        if (size <= 0) {
            size = 10;
        }

        // Prevent excessively large requests
        if (size > 100) {
            size = 100;
        }


        // --------------------------------------
        // Normalize search
        // --------------------------------------

        if (search != null) {
            search = search.trim();

            if (search.isEmpty()) {
                search = null;
            }
        }


        // --------------------------------------
        // Create pageable
        // --------------------------------------

        Pageable pageable =
                PageRequest.of(page, size);


        // --------------------------------------
        // Search donors
        // --------------------------------------

        Page<Donor> donorPage =
                donorRepository.searchAdminDonors(
                        search,
                        bloodGroup,
                        eligible,
                        available,
                        active,
                        pageable
                );


        // --------------------------------------
        // Convert Donor → AdminDonorResponse
        // --------------------------------------

        Page<AdminDonorResponse> responsePage =
                donorPage.map(this::toAdminDonorResponse);


        // --------------------------------------
        // Build response
        // --------------------------------------

        return AdminDonorListResponse.builder()

                .donors(responsePage.getContent())

                .currentPage(responsePage.getNumber())

                .pageSize(responsePage.getSize())

                .totalDonors(responsePage.getTotalElements())

                .totalPages(responsePage.getTotalPages())

                .hasNext(responsePage.hasNext())

                .hasPrevious(responsePage.hasPrevious())

                .build();
    }


    // ==========================================
    // GET DONOR BY ID
    // ==========================================

    @Transactional(readOnly = true)
    public AdminDonorResponse getDonorById(
            Long donorId
    ) {

        Donor donor =
                donorRepository.findById(donorId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Donor not found with id: "
                                                + donorId
                                )
                        );

        return toAdminDonorResponse(donor);
    }


    // ==========================================
    // UPDATE DONOR
    // ==========================================

    public AdminDonorResponse updateDonor(
            Long donorId,
            AdminDonorUpdateRequest request
    ) {

        // --------------------------------------
        // Find donor
        // --------------------------------------

        Donor donor =
                donorRepository.findById(donorId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Donor not found with id: "
                                                + donorId
                                )
                        );


        // --------------------------------------
        // Validate phone number uniqueness
        // --------------------------------------

        if (request.getPhoneNumber() != null
                && !request.getPhoneNumber()
                .equals(donor.getPhoneNumber())) {

            donorRepository.findByPhoneNumber(
                    request.getPhoneNumber()
            ).ifPresent(existingDonor -> {

                if (!existingDonor.getId()
                        .equals(donorId)) {

                    throw new IllegalArgumentException(
                            "Phone number is already registered."
                    );
                }
            });
        }


        // --------------------------------------
        // Update personal information
        // --------------------------------------

        donor.setFullName(
                request.getFullName()
        );


        // --------------------------------------
        // Update phone
        // --------------------------------------

        if (request.getPhoneNumber() != null) {

            donor.setPhoneNumber(
                    request.getPhoneNumber()
            );
        }


        // --------------------------------------
        // Update location
        // --------------------------------------

        donor.setCity(
                request.getCity()
        );

        donor.setDistrict(
                request.getDistrict()
        );

        donor.setState(
                request.getState()
        );

        donor.setPincode(
                request.getPincode()
        );


        // --------------------------------------
        // Update medical information
        // --------------------------------------

        if (request.getWeight() != null) {

            donor.setWeight(
                    request.getWeight()
            );
        }

        if (request.getHemoglobinLevel() != null) {

            donor.setHemoglobinLevel(
                    request.getHemoglobinLevel()
            );
        }


        // --------------------------------------
        // Update availability
        // --------------------------------------

        if (request.getAvailable() != null) {

            donor.setAvailable(
                    request.getAvailable()
            );
        }


        // --------------------------------------
        // Update coordinates
        // --------------------------------------

        if (request.getLatitude() != null) {

            donor.setLatitude(
                    request.getLatitude()
            );
        }

        if (request.getLongitude() != null) {

            donor.setLongitude(
                    request.getLongitude()
            );
        }


        // --------------------------------------
        // Save donor
        // --------------------------------------

        Donor updatedDonor =
                donorRepository.save(donor);


        // --------------------------------------
        // Return response
        // --------------------------------------

        return toAdminDonorResponse(
                updatedDonor
        );
    }


    // ==========================================
    // UPDATE ACCOUNT STATUS
    // ==========================================
    //
    // User.enabled
    //
    // true  → donor can login
    // false → donor cannot login
    //
    // ==========================================

    public AdminDonorResponse updateAccountStatus(
            Long donorId,
            AdminDonorAccountStatusRequest request
    ) {

        // --------------------------------------
        // Find donor
        // --------------------------------------

        Donor donor =
                donorRepository.findById(donorId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Donor not found with id: "
                                                + donorId
                                )
                        );


        // --------------------------------------
        // Get associated User
        // --------------------------------------

        User user =
                donor.getUser();

        if (user == null) {

            throw new ResourceNotFoundException(
                    "User account not found for donor."
            );
        }


        // --------------------------------------
        // Update account status
        // --------------------------------------

        user.setEnabled(
                request.getEnabled()
        );


        // --------------------------------------
        // Save User
        // --------------------------------------

        userRepository.save(user);


        // --------------------------------------
        // Return donor response
        // --------------------------------------

        return toAdminDonorResponse(
                donor
        );
    }


    // ==========================================
    // UPDATE DONOR ACTIVE STATUS
    // ==========================================
    //
    // Donor.active
    //
    // true  → active donor profile
    // false → deactivated donor profile
    //
    // ==========================================

    public AdminDonorResponse updateActiveStatus(
            Long donorId,
            AdminDonorActiveRequest request
    ) {

        Donor donor =
                donorRepository.findById(donorId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Donor not found with id: "
                                                + donorId
                                )
                        );


        // --------------------------------------
        // Update active status
        // --------------------------------------

        donor.setActive(
                request.getActive()
        );


        // --------------------------------------
        // Save
        // --------------------------------------

        Donor updatedDonor =
                donorRepository.save(donor);


        // --------------------------------------
        // Return response
        // --------------------------------------

        return toAdminDonorResponse(
                updatedDonor
        );
    }


    // ==========================================
    // UPDATE AI STATUS
    // ==========================================
    //
    // Donor.aiEnabled
    //
    // true  → AI may recommend donor
    // false → AI must exclude donor
    //
    // ==========================================

    public AdminDonorResponse updateAiStatus(
            Long donorId,
            AdminDonorAiRequest request
    ) {

        Donor donor =
                donorRepository.findById(donorId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Donor not found with id: "
                                                + donorId
                                )
                        );


        // --------------------------------------
        // Update AI status
        // --------------------------------------

        donor.setAiEnabled(
                request.getAiEnabled()
        );


        // --------------------------------------
        // Save
        // --------------------------------------

        Donor updatedDonor =
                donorRepository.save(donor);


        // --------------------------------------
        // Return response
        // --------------------------------------

        return toAdminDonorResponse(
                updatedDonor
        );
    }


    // ==========================================
    // CONVERT DONOR → ADMIN RESPONSE
    // ==========================================

    private AdminDonorResponse toAdminDonorResponse(
            Donor donor
    ) {

        // --------------------------------------
        // Get associated User
        // --------------------------------------

        User user =
                donor.getUser();


        // --------------------------------------
        // Build response
        // --------------------------------------

        return AdminDonorResponse.builder()

                // ----------------------------------
                // Identification
                // ----------------------------------

                .id(donor.getId())

                .userId(
                        user != null
                                ? user.getId()
                                : null
                )


                // ----------------------------------
                // Account
                // ----------------------------------

                .email(
                        donor.getEmail()
                )

                .enabled(
                        user != null
                                ? user.getEnabled()
                                : false
                )


                // ----------------------------------
                // Personal information
                // ----------------------------------

                .fullName(
                        donor.getFullName()
                )

                .age(
                        donor.getAge()
                )

                .gender(
                        donor.getGender()
                )

                .bloodGroup(
                        donor.getBloodGroup()
                )

                .phoneNumber(
                        donor.getPhoneNumber()
                )


                // ----------------------------------
                // Location
                // ----------------------------------

                .city(
                        donor.getCity()
                )

                .district(
                        donor.getDistrict()
                )

                .state(
                        donor.getState()
                )

                .pincode(
                        donor.getPincode()
                )

                .latitude(
                        donor.getLatitude()
                )

                .longitude(
                        donor.getLongitude()
                )


                // ----------------------------------
                // Medical information
                // ----------------------------------

                .weight(
                        donor.getWeight()
                )

                .hemoglobinLevel(
                        donor.getHemoglobinLevel()
                )

                .lastDonationDate(
                        donor.getLastDonationDate()
                )

                .pregnant(
                        donor.getPregnant()
                )

                .breastfeeding(
                        donor.getBreastfeeding()
                )

                .recentTattoo(
                        donor.getRecentTattoo()
                )

                .recentIllness(
                        donor.getRecentIllness()
                )

                .recentTravel(
                        donor.getRecentTravel()
                )

                .hivPositive(
                        donor.getHivPositive()
                )

                .drugUsage(
                        donor.getDrugUsage()
                )


                // ----------------------------------
                // Donor status
                // ----------------------------------

                .eligible(
                        donor.getEligible()
                )

                .eligibilityReason(
                        donor.getEligibilityReason()
                )

                .available(
                        donor.getAvailable()
                )

                .active(
                        donor.getActive()
                )


                // ----------------------------------
                // AI information
                // ----------------------------------

                .reliabilityScore(
                        donor.getReliabilityScore()
                )

                .responseRate(
                        donor.getResponseRate()
                )

                .averageResponseTime(
                        donor.getAverageResponseTime()
                )

                .successfulDonations(
                        donor.getSuccessfulDonations()
                )

                .totalDonations(
                        donor.getTotalDonations()
                )

                .totalRequestsAccepted(
                        donor.getTotalRequestsAccepted()
                )

                .totalRequestsRejected(
                        donor.getTotalRequestsRejected()
                )

                .cancelledRequests(
                        donor.getCancelledRequests()
                )

                .emergencyResponses(
                        donor.getEmergencyResponses()
                )

                .totalLogins(
                        donor.getTotalLogins()
                )

                .aiEnabled(
                        donor.getAiEnabled()
                )

                .lastActive(
                        donor.getLastActive()
                )


                // ----------------------------------
                // Audit
                // ----------------------------------

                .createdAt(
                        donor.getCreatedAt()
                )

                .updatedAt(
                        donor.getUpdatedAt()
                )


                .build();
    }
}