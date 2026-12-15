package com.smartblood.backend.repository.admin;

import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.enums.donor.BloodGroup;
import java.time.LocalDateTime;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;


/**
 * ==========================================================
 * ADMIN BLOOD REQUEST REPOSITORY
 * ==========================================================
 *
 * Handles Blood Request operations required by
 * the Admin Blood Request Management module.
 *
 * Existing BloodRequestRepository is NOT modified.
 *
 * Supports:
 *
 * 1. Search requests
 * 2. Filter by blood group
 * 3. Filter by status
 * 4. Filter by active status
 * 5. Pagination
 * 6. Individual request lookup
 * 7. Hospital-based filtering
 * 8. Blood Bank-based filtering
 *
 * ==========================================================
 */

@Repository
public interface AdminBloodRequestRepository
        extends JpaRepository<BloodRequest, Long> {


    // ==========================================================
    // ADMIN SEARCH + FILTER
    // ==========================================================

    /**
     * Search Blood Requests with optional filters.
     *
     * Search fields:
     *
     * - Request ID
     * - Patient Name
     * - Patient Contact
     * - Hospital Name
     * - Hospital City
     * - Hospital District
     *
     * Optional filters:
     *
     * - Blood Group
     * - Request Status
     * - Active Status
     *
     * Results are paginated.
     */

    @Query("""
            SELECT br
            FROM BloodRequest br
            LEFT JOIN br.hospital h
            WHERE
                (
                    :search IS NULL
                    OR :search = ''
                    OR LOWER(br.patientName)
                        LIKE LOWER(CONCAT('%', :search, '%'))
                    OR LOWER(br.patientContactMobile)
                        LIKE LOWER(CONCAT('%', :search, '%'))
                    OR LOWER(h.hospitalName)
                        LIKE LOWER(CONCAT('%', :search, '%'))
                    OR LOWER(h.city)
                        LIKE LOWER(CONCAT('%', :search, '%'))
                    OR LOWER(h.district)
                        LIKE LOWER(CONCAT('%', :search, '%'))
                    OR CAST(br.id AS string)
                        LIKE CONCAT('%', :search, '%')
                )
            AND (
                    :bloodGroup IS NULL
                    OR br.bloodGroup = :bloodGroup
                )
            AND (
                    :status IS NULL
                    OR br.status = :status
                )
            AND (
                    :active IS NULL
                    OR br.active = :active
                )
            ORDER BY br.createdAt DESC
            """)
    Page<BloodRequest> searchBloodRequests(

            @Param("search")
            String search,

            @Param("bloodGroup")
            BloodGroup bloodGroup,

            @Param("status")
            RequestStatus status,

            @Param("active")
            Boolean active,

            Pageable pageable
    );
// ==========================================================
// ADMIN SEARCH + FILTER + DATE RANGE
// ==========================================================
//
// Existing searchBloodRequests() is NOT modified.
//
// This method is specifically for Admin Blood Request
// Management with optional From Date and To Date.
//
// ==========================================================

    @Query("""
        SELECT br
        FROM BloodRequest br
        LEFT JOIN br.hospital h
        WHERE
            (
                :search IS NULL
                OR :search = ''
                OR LOWER(br.patientName)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(br.patientContactMobile)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(h.hospitalName)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(h.city)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(h.district)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR CAST(br.id AS string)
                    LIKE CONCAT('%', :search, '%')
            )
        AND (
                :bloodGroup IS NULL
                OR br.bloodGroup = :bloodGroup
            )
        AND (
                :status IS NULL
                OR br.status = :status
            )
        AND (
                :active IS NULL
                OR br.active = :active
            )
        AND (
                :fromDate IS NULL
                OR br.createdAt >= :fromDate
            )
        AND (
                :toDate IS NULL
                OR br.createdAt <= :toDate
            )
        ORDER BY br.createdAt DESC
        """)
    Page<BloodRequest> searchBloodRequestsByDateRange(

            @Param("search")
            String search,

            @Param("bloodGroup")
            BloodGroup bloodGroup,

            @Param("status")
            RequestStatus status,

            @Param("active")
            Boolean active,

            @Param("fromDate")
            LocalDateTime fromDate,

            @Param("toDate")
            LocalDateTime toDate,

            Pageable pageable
    );
    // ==========================================================
    // SIMPLE ADMIN SEARCH
    // ==========================================================

    default Page<BloodRequest> searchBloodRequests(
            String search,
            RequestStatus status,
            Pageable pageable
    ) {

        return searchBloodRequests(
                search,
                null,
                status,
                null,
                pageable
        );
    }
    // ==========================================================
    // ADMIN DATE + STATUS FILTER
    // ==========================================================

    /**
     * Filter Blood Requests by creation date range and status.
     *
     * Used specifically by the Admin Blood Request Management
     * module.
     *
     * Filters:
     *
     * - From Date
     * - To Date
     * - Request Status
     *
     * Results are ordered from newest to oldest
     * and returned with pagination.
     */

    @Query("""
            SELECT br
            FROM BloodRequest br
            LEFT JOIN br.hospital h
            WHERE
                (:fromDate IS NULL
                    OR br.createdAt >= :fromDate)

            AND (:toDate IS NULL
                    OR br.createdAt <= :toDate)

            AND (:status IS NULL
                    OR br.status = :status)

            ORDER BY br.createdAt DESC
            """)
    Page<BloodRequest> filterBloodRequestsByDate(

            @Param("fromDate")
            LocalDateTime fromDate,

            @Param("toDate")
            LocalDateTime toDate,

            @Param("status")
            RequestStatus status,

            Pageable pageable
    );
    // ==========================================================
    // ACTIVE REQUESTS
    // ==========================================================

    Page<BloodRequest> findByActive(
            Boolean active,
            Pageable pageable
    );


    // ==========================================================
    // STATUS
    // ==========================================================

    Page<BloodRequest> findByStatus(
            RequestStatus status,
            Pageable pageable
    );


    // ==========================================================
    // STATUS + ACTIVE
    // ==========================================================

    Page<BloodRequest> findByStatusAndActive(
            RequestStatus status,
            Boolean active,
            Pageable pageable
    );


    // ==========================================================
    // BLOOD GROUP
    // ==========================================================

    Page<BloodRequest> findByBloodGroup(
            BloodGroup bloodGroup,
            Pageable pageable
    );


    // ==========================================================
    // BLOOD GROUP + STATUS
    // ==========================================================

    Page<BloodRequest> findByBloodGroupAndStatus(
            BloodGroup bloodGroup,
            RequestStatus status,
            Pageable pageable
    );


    // ==========================================================
    // BLOOD GROUP + ACTIVE
    // ==========================================================

    Page<BloodRequest> findByBloodGroupAndActive(
            BloodGroup bloodGroup,
            Boolean active,
            Pageable pageable
    );


    // ==========================================================
    // BLOOD GROUP + STATUS + ACTIVE
    // ==========================================================

    Page<BloodRequest> findByBloodGroupAndStatusAndActive(
            BloodGroup bloodGroup,
            RequestStatus status,
            Boolean active,
            Pageable pageable
    );


    // ==========================================================
    // HOSPITAL
    // ==========================================================

    Page<BloodRequest> findByHospital_Id(
            Long hospitalId,
            Pageable pageable
    );


    // ==========================================================
    // HOSPITAL + ACTIVE
    // ==========================================================

    Page<BloodRequest> findByHospital_IdAndActive(
            Long hospitalId,
            Boolean active,
            Pageable pageable
    );


    // ==========================================================
    // HOSPITAL + STATUS
    // ==========================================================

    Page<BloodRequest> findByHospital_IdAndStatus(
            Long hospitalId,
            RequestStatus status,
            Pageable pageable
    );


    // ==========================================================
    // BLOOD BANK
    // ==========================================================

    Page<BloodRequest>
    findByFulfilledByBloodBank_Id(
            Long bloodBankId,
            Pageable pageable
    );


    // ==========================================================
    // BLOOD BANK + ACTIVE
    // ==========================================================

    Page<BloodRequest>
    findByFulfilledByBloodBank_IdAndActive(
            Long bloodBankId,
            Boolean active,
            Pageable pageable
    );


    // ==========================================================
    // BLOOD BANK + STATUS
    // ==========================================================

    Page<BloodRequest>
    findByFulfilledByBloodBank_IdAndStatus(
            Long bloodBankId,
            RequestStatus status,
            Pageable pageable
    );


    // ==========================================================
    // DASHBOARD COUNTS
    // ==========================================================

    long countByActive(
            Boolean active
    );


    long countByStatus(
            RequestStatus status
    );


    long countByStatusAndActive(
            RequestStatus status,
            Boolean active
    );


    long countByBloodGroup(
            BloodGroup bloodGroup
    );


    long countByBloodGroupAndActive(
            BloodGroup bloodGroup,
            Boolean active
    );


    // ==========================================================
    // HOSPITAL COUNTS
    // ==========================================================

    long countByHospital_Id(
            Long hospitalId
    );


    long countByHospital_IdAndActive(
            Long hospitalId,
            Boolean active
    );


    long countByHospital_IdAndStatus(
            Long hospitalId,
            RequestStatus status
    );


    // ==========================================================
    // BLOOD BANK COUNTS
    // ==========================================================

    long countByFulfilledByBloodBank_Id(
            Long bloodBankId
    );


    long countByFulfilledByBloodBank_IdAndActive(
            Long bloodBankId,
            Boolean active
    );


    long countByFulfilledByBloodBank_IdAndStatus(
            Long bloodBankId,
            RequestStatus status
    );
}