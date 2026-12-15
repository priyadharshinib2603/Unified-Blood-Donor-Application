package com.smartblood.backend.repository.bloodbank;

import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.enums.donor.BloodGroup;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface BloodRequestRepository
        extends JpaRepository<BloodRequest, Long> {

    // ==========================================================
    // BLOOD GROUP
    // ==========================================================

    List<BloodRequest> findByBloodGroup(
            BloodGroup bloodGroup
    );

    List<BloodRequest> findByBloodGroupAndActive(
            BloodGroup bloodGroup,
            Boolean active
    );


    // ==========================================================
    // STATUS
    // ==========================================================

    List<BloodRequest> findByStatus(
            RequestStatus status
    );

    List<BloodRequest> findByActiveAndStatus(
            Boolean active,
            RequestStatus status
    );


    // ==========================================================
    // HOSPITAL
    // ==========================================================

    List<BloodRequest> findByHospital_Id(
            Long hospitalId
    );

    List<BloodRequest> findByHospital_IdAndActive(
            Long hospitalId,
            Boolean active
    );


    // ==========================================================
    // REQUEST BY HOSPITAL
    // ==========================================================

    Optional<BloodRequest>
    findByIdAndHospital_IdAndActive(
            Long id,
            Long hospitalId,
            Boolean active
    );


    // ==========================================================
    // ACTIVE REQUEST BY ID
    // ==========================================================

    Optional<BloodRequest>
    findByIdAndActive(
            Long id,
            Boolean active
    );


    // ==========================================================
    // REQUIRED DATE
    // ==========================================================

    List<BloodRequest> findByRequiredDate(
            LocalDate requiredDate
    );

    List<BloodRequest> findByRequiredDateAndActive(
            LocalDate requiredDate,
            Boolean active
    );


    // ==========================================================
    // REQUIRED BEFORE
    // ==========================================================

    @Query("""
            SELECT br
            FROM BloodRequest br
            WHERE br.requiredBefore = :requiredBefore
            """)
    List<BloodRequest> findByRequiredBefore(
            @Param("requiredBefore")
            LocalDateTime requiredBefore
    );


    @Query("""
            SELECT br
            FROM BloodRequest br
            WHERE br.requiredBefore <= :requiredBefore
            AND br.active = :active
            """)
    List<BloodRequest> findByRequiredBeforeLessThanEqualAndActive(
            @Param("requiredBefore")
            LocalDateTime requiredBefore,

            @Param("active")
            Boolean active
    );


    // ==========================================================
    // BLOOD GROUP + STATUS
    // ==========================================================

    List<BloodRequest>
    findByBloodGroupAndStatus(
            BloodGroup bloodGroup,
            RequestStatus status
    );


    // ==========================================================
    // BLOOD GROUP + ACTIVE + STATUS
    // ==========================================================

    List<BloodRequest>
    findByBloodGroupAndActiveAndStatus(
            BloodGroup bloodGroup,
            Boolean active,
            RequestStatus status
    );


    // ==========================================================
    // HOSPITAL + STATUS
    // ==========================================================

    List<BloodRequest>
    findByHospital_IdAndStatus(
            Long hospitalId,
            RequestStatus status
    );

    List<BloodRequest>
    findByHospital_IdAndActiveAndStatus(
            Long hospitalId,
            Boolean active,
            RequestStatus status
    );


    // ==========================================================
    // ACTIVE REQUESTS
    // ==========================================================

    List<BloodRequest> findByActive(
            Boolean active
    );


    // ==========================================================
    // FULFILLED BY BLOOD BANK
    // ==========================================================

    List<BloodRequest>
    findByFulfilledByBloodBank(
            BloodBank bloodBank
    );

    List<BloodRequest>
    findByFulfilledByBloodBankAndActive(
            BloodBank bloodBank,
            Boolean active
    );

    List<BloodRequest>
    findByFulfilledByBloodBank_Id(
            Long bloodBankId
    );

    List<BloodRequest>
    findByFulfilledByBloodBank_IdAndActive(
            Long bloodBankId,
            Boolean active
    );


    // ==========================================================
    // BLOOD BANK + STATUS
    // ==========================================================

    List<BloodRequest>
    findByFulfilledByBloodBank_IdAndStatus(
            Long bloodBankId,
            RequestStatus status
    );

    List<BloodRequest>
    findByFulfilledByBloodBank_IdAndActiveAndStatus(
            Long bloodBankId,
            Boolean active,
            RequestStatus status
    );


    // ==========================================================
    // RESERVED UNITS
    // ==========================================================

    List<BloodRequest>
    findByReservedUnitsGreaterThan(
            Integer units
    );

    List<BloodRequest>
    findByReservedUnitsGreaterThanAndActive(
            Integer units,
            Boolean active
    );


    // ==========================================================
    // AI PROCESSING
    // ==========================================================

    List<BloodRequest>
    findByAiProcessed(
            Boolean aiProcessed
    );

    List<BloodRequest>
    findByAiProcessedAndActive(
            Boolean aiProcessed,
            Boolean active
    );


    // ==========================================================
    // AI PRIORITY
    // ==========================================================

    List<BloodRequest>
    findByAiPriorityScoreGreaterThanEqual(
            Double priorityScore
    );

    List<BloodRequest>
    findByAiPriorityScoreGreaterThanEqualAndActive(
            Double priorityScore,
            Boolean active
    );


    // ==========================================================
    // DASHBOARD COUNTS
    // ==========================================================

    long countByStatus(
            RequestStatus status
    );

    long countByBloodGroup(
            BloodGroup bloodGroup
    );

    long countByActive(
            Boolean active
    );

    long countByStatusAndActive(
            RequestStatus status,
            Boolean active
    );

    long countByBloodGroupAndActive(
            BloodGroup bloodGroup,
            Boolean active
    );


    // ==========================================================
    // HOSPITAL STATISTICS
    // ==========================================================

    long countByHospital_Id(
            Long hospitalId
    );

    long countByHospital_IdAndStatus(
            Long hospitalId,
            RequestStatus status
    );

    long countByHospital_IdAndActive(
            Long hospitalId,
            Boolean active
    );

    long countByHospital_IdAndActiveAndStatus(
            Long hospitalId,
            Boolean active,
            RequestStatus status
    );


    // ==========================================================
    // BLOOD BANK STATISTICS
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

    long countByFulfilledByBloodBank_IdAndActiveAndStatus(
            Long bloodBankId,
            Boolean active,
            RequestStatus status
    );


    // ==========================================================
    // AI STATISTICS
    // ==========================================================

    long countByAiProcessed(
            Boolean aiProcessed
    );

    long countByAiProcessedAndActive(
            Boolean aiProcessed,
            Boolean active
    );


    // ==========================================================
    // REQUEST DATE STATISTICS
    // ==========================================================

    long countByRequiredDate(
            LocalDate requiredDate
    );

    long countByRequiredDateAndActive(
            LocalDate requiredDate,
            Boolean active
    );


    // ==========================================================
    // ACTIVE REQUESTS - COMMON
    // ==========================================================

    List<BloodRequest> findByActiveTrue();


    List<BloodRequest>
    findByActiveTrueAndStatus(
            RequestStatus status
    );


    List<BloodRequest>
    findByActiveTrueAndStatusAndBloodGroup(
            RequestStatus status,
            BloodGroup bloodGroup
    );
}