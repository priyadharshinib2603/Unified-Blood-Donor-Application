package com.smartblood.backend.service.admin;

import com.smartblood.backend.dto.admin.request.AdminBloodRequestUpdateRequest;
import com.smartblood.backend.dto.admin.response.AdminBloodRequestListResponse;
import com.smartblood.backend.dto.admin.response.AdminBloodRequestResponse;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.repository.admin.AdminBloodRequestRepository;
import com.smartblood.backend.dto.admin.response.AdminBloodRequestDashboardResponse;
import lombok.RequiredArgsConstructor;
import java.time.LocalDate;
import java.time.LocalDateTime;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.smartblood.backend.enums.donor.BloodGroup;
@Service
@RequiredArgsConstructor
public class AdminBloodRequestService {

    private final AdminBloodRequestRepository adminBloodRequestRepository;


    // ==========================================================
    // GET ALL BLOOD REQUESTS
    // ==========================================================

    @Transactional(readOnly = true)
    public AdminBloodRequestListResponse getBloodRequests(
            String search,
            BloodGroup bloodGroup,
            RequestStatus status,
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

        Page<BloodRequest> requestPage =
                adminBloodRequestRepository.searchBloodRequests(
                        search,
                        bloodGroup,
                        status,
                        active,
                        pageable
                );

        return new AdminBloodRequestListResponse(

                requestPage
                        .getContent()
                        .stream()
                        .map(this::mapToResponse)
                        .toList(),

                requestPage.getNumber(),

                requestPage.getTotalPages(),

                requestPage.getTotalElements(),

                requestPage.hasNext(),

                requestPage.hasPrevious()
        );
    }
    // ==========================================================
    // FILTER BLOOD REQUESTS BY DATE + STATUS
    // ==========================================================

    /**
     * Filter Admin Blood Requests by creation date range
     * and request status.
     *
     * From Date:
     * Starts at 00:00:00
     *
     * To Date:
     * Ends at 23:59:59.999999999
     *
     * This allows the Admin UI to filter requests
     * using normal calendar dates.
     */

    @Transactional(readOnly = true)
    public AdminBloodRequestListResponse filterBloodRequestsByDate(
            LocalDate fromDate,
            LocalDate toDate,
            RequestStatus status,
            int page,
            int size
    ) {

        // ------------------------------------------------------
        // PAGINATION VALIDATION
        // ------------------------------------------------------

        if (page < 0) {
            page = 0;
        }

        if (size <= 0) {
            size = 10;
        }

        if (size > 100) {
            size = 100;
        }


        // ------------------------------------------------------
        // DATE RANGE
        // ------------------------------------------------------

        LocalDateTime fromDateTime = null;
        LocalDateTime toDateTime = null;

        if (fromDate != null) {

            fromDateTime =
                    fromDate.atStartOfDay();
        }

        if (toDate != null) {

            toDateTime =
                    toDate.atTime(
                            23,
                            59,
                            59,
                            999_999_999
                    );
        }


        // ------------------------------------------------------
        // PAGINATION
        // ------------------------------------------------------

        Pageable pageable =
                PageRequest.of(
                        page,
                        size,
                        Sort.by(
                                Sort.Direction.DESC,
                                "createdAt"
                        )
                );


        // ------------------------------------------------------
        // DATABASE QUERY
        // ------------------------------------------------------

        Page<BloodRequest> requestPage =
                adminBloodRequestRepository
                        .filterBloodRequestsByDate(
                                fromDateTime,
                                toDateTime,
                                status,
                                pageable
                        );


        // ------------------------------------------------------
        // RESPONSE
        // ------------------------------------------------------

        return new AdminBloodRequestListResponse(

                requestPage
                        .getContent()
                        .stream()
                        .map(this::mapToResponse)
                        .toList(),

                requestPage.getNumber(),

                requestPage.getTotalPages(),

                requestPage.getTotalElements(),

                requestPage.hasNext(),

                requestPage.hasPrevious()
        );
    }

// ==========================================================
// GET BLOOD REQUESTS WITH DATE FILTER
// ==========================================================
//
// Existing getBloodRequests() is NOT modified.
//
// Used only by Admin Blood Request Management.
//
// ==========================================================

    @Transactional(readOnly = true)
    public AdminBloodRequestListResponse getBloodRequestsByDateRange(

            String search,

            BloodGroup bloodGroup,

            RequestStatus status,

            Boolean active,

            LocalDate fromDate,

            LocalDate toDate,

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


        // ==========================================================
        // VALIDATE DATE RANGE
        // ==========================================================

        if (fromDate != null &&
                toDate != null &&
                fromDate.isAfter(toDate)) {

            throw new IllegalArgumentException(
                    "From date cannot be after To date."
            );
        }


        // ==========================================================
        // CONVERT LOCAL DATE → DATE TIME
        // ==========================================================

        LocalDateTime fromDateTime = null;

        LocalDateTime toDateTime = null;


        if (fromDate != null) {

            fromDateTime =
                    fromDate.atStartOfDay();
        }


        if (toDate != null) {

            toDateTime =
                    toDate.atTime(
                            23,
                            59,
                            59,
                            999_999_999
                    );
        }


        // ==========================================================
        // PAGINATION
        // ==========================================================

        Pageable pageable =
                PageRequest.of(
                        page,
                        size,
                        Sort.by(
                                Sort.Direction.DESC,
                                "createdAt"
                        )
                );


        // ==========================================================
        // DATABASE QUERY
        // ==========================================================

        Page<BloodRequest> requestPage =
                adminBloodRequestRepository
                        .searchBloodRequestsByDateRange(

                                search,

                                bloodGroup,

                                status,

                                active,

                                fromDateTime,

                                toDateTime,

                                pageable
                        );


        // ==========================================================
        // RESPONSE
        // ==========================================================

        return new AdminBloodRequestListResponse(

                requestPage
                        .getContent()
                        .stream()
                        .map(this::mapToResponse)
                        .toList(),

                requestPage.getNumber(),

                requestPage.getTotalPages(),

                requestPage.getTotalElements(),

                requestPage.hasNext(),

                requestPage.hasPrevious()
        );
    }
    // ==========================================================
    // GET SINGLE BLOOD REQUEST
    // ==========================================================

    @Transactional(readOnly = true)
    public AdminBloodRequestResponse getBloodRequest(
            Long requestId
    ) {

        BloodRequest request =
                adminBloodRequestRepository
                        .findById(requestId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Blood request not found with ID: "
                                                + requestId
                                )
                        );

        return mapToResponse(request);
    }


    // ==========================================================
    // UPDATE REQUEST STATUS
    // ==========================================================

    @Transactional
    public AdminBloodRequestResponse updateRequestStatus(
            Long requestId,
            AdminBloodRequestUpdateRequest request
    ) {

        BloodRequest bloodRequest =
                adminBloodRequestRepository
                        .findById(requestId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Blood request not found with ID: "
                                                + requestId
                                )
                        );


        // ------------------------------------------------------
        // UPDATE STATUS
        // ------------------------------------------------------

        if (request.getStatus() != null) {

            bloodRequest.setStatus(
                    request.getStatus()
            );
        }


        BloodRequest updatedRequest =
                adminBloodRequestRepository.save(
                        bloodRequest
                );

        return mapToResponse(updatedRequest);
    }

    // ==========================================================
// ACTIVATE / DEACTIVATE BLOOD REQUEST
// ==========================================================

    @Transactional
    public AdminBloodRequestResponse updateActiveStatus(
            Long requestId,
            Boolean active
    ) {

        BloodRequest bloodRequest =
                adminBloodRequestRepository
                        .findById(requestId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Blood request not found with ID: "
                                                + requestId
                                )
                        );

        if (active == null) {
            throw new IllegalArgumentException(
                    "Active status is required."
            );
        }

        bloodRequest.setActive(active);

        BloodRequest updatedRequest =
                adminBloodRequestRepository.save(
                        bloodRequest
                );

        return mapToResponse(updatedRequest);
    }

// ==========================================================
// ADMIN BLOOD REQUEST DASHBOARD
// ==========================================================

    @Transactional(readOnly = true)
    public AdminBloodRequestDashboardResponse getDashboardStatistics() {

        long totalRequests =
                adminBloodRequestRepository.count();

        long activeRequests =
                adminBloodRequestRepository.countByActive(true);

        long inactiveRequests =
                adminBloodRequestRepository.countByActive(false);


        // ==========================================================
        // STATUS COUNTS
        // ==========================================================

        long pendingRequests =
                adminBloodRequestRepository.countByStatus(
                        RequestStatus.PENDING
                );

        long approvedRequests =
                adminBloodRequestRepository.countByStatus(
                        RequestStatus.APPROVED
                );

        long donorAssignedRequests =
                adminBloodRequestRepository.countByStatus(
                        RequestStatus.DONOR_ASSIGNED
                );

        long fulfilledRequests =
                adminBloodRequestRepository.countByStatus(
                        RequestStatus.FULFILLED
                );

        long completedRequests =
                adminBloodRequestRepository.countByStatus(
                        RequestStatus.COMPLETED
                );

        long rejectedRequests =
                adminBloodRequestRepository.countByStatus(
                        RequestStatus.REJECTED
                );

        long cancelledRequests =
                adminBloodRequestRepository.countByStatus(
                        RequestStatus.CANCELLED
                );

        long expiredRequests =
                adminBloodRequestRepository.countByStatus(
                        RequestStatus.EXPIRED
                );


        return new AdminBloodRequestDashboardResponse(

                totalRequests,

                activeRequests,

                inactiveRequests,

                pendingRequests,

                approvedRequests,

                donorAssignedRequests,

                fulfilledRequests,

                completedRequests,

                rejectedRequests,

                cancelledRequests,

                expiredRequests
        );
    }

    // ==========================================================
    // ENTITY → RESPONSE
    // ==========================================================

    private AdminBloodRequestResponse mapToResponse(
            BloodRequest request
    ) {

        AdminBloodRequestResponse response =
                new AdminBloodRequestResponse();


        // ======================================================
        // REQUEST INFORMATION
        // ======================================================

        response.setId(
                request.getId()
        );

        response.setReservedUnits(
                request.getReservedUnits()
        );


        // ======================================================
        // PATIENT INFORMATION
        // ======================================================

        response.setPatientName(
                request.getPatientName()
        );

        response.setPatientAge(
                request.getPatientAge()
        );

        response.setPatientContactMobile(
                request.getPatientContactMobile()
        );


        // ======================================================
        // BLOOD REQUIREMENT
        // ======================================================

        response.setBloodGroup(
                request.getBloodGroup()
        );

        response.setUnitsRequired(
                request.getUnitsRequired()
        );

        response.setReason(
                request.getReason()
        );


        // ======================================================
        // URGENCY INFORMATION
        // ======================================================

        if (request.getPatientCondition() != null) {

            response.setPatientCondition(
                    request.getPatientCondition().name()
            );

        } else {

            response.setPatientCondition(null);
        }

        response.setUrgencyLevel(
                request.getUrgencyLevel()
        );

        response.setRequiredDate(
                request.getRequiredDate()
        );

        response.setRequiredBefore(
                request.getRequiredBefore()
        );


        // ======================================================
        // CONTACT INFORMATION
        // ======================================================

        response.setContactPersonName(
                request.getContactPersonName()
        );

        response.setContactPersonMobile(
                request.getContactPersonMobile()
        );


        // ======================================================
        // REQUEST STATUS
        // ======================================================

        response.setStatus(
                request.getStatus()
        );

        response.setActive(
                request.getActive()
        );


        // ======================================================
        // AI INFORMATION
        // ======================================================

        response.setAiPriorityScore(
                request.getAiPriorityScore()
        );

        response.setAiProcessed(
                request.getAiProcessed()
        );

        response.setRecommendedDonors(
                request.getRecommendedDonors()
        );

        response.setAiDecision(
                request.getAiDecision()
        );

        response.setSearchRadiusKm(
                request.getSearchRadiusKm()
        );


        // ======================================================
        // HOSPITAL INFORMATION
        // ======================================================

        if (request.getHospital() != null) {

            response.setHospitalId(
                    request.getHospital().getId()
            );

            response.setHospitalName(
                    request.getHospital().getHospitalName()
            );

            response.setHospitalCity(
                    request.getHospital().getCity()
            );

            response.setHospitalDistrict(
                    request.getHospital().getDistrict()
            );

            response.setHospitalState(
                    request.getHospital().getState()
            );
        }


        // ======================================================
        // BLOOD BANK INFORMATION
        // ======================================================
        //
        // BloodBank entity has not been provided yet.
        // Therefore we intentionally do not map the
        // blood-bank name/id until its actual fields
        // are confirmed.
        // ======================================================


        // ======================================================
        // AUDIT INFORMATION
        // ======================================================

        response.setCreatedAt(
                request.getCreatedAt()
        );

        response.setUpdatedAt(
                request.getUpdatedAt()
        );


        return response;
    }
}