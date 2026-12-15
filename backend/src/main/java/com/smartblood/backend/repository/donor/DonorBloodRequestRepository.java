package com.smartblood.backend.repository.donor;

import com.smartblood.backend.entity.donor.DonorBloodRequest;
import com.smartblood.backend.enums.donor.DonorRequestRadius;
import com.smartblood.backend.enums.donor.DonorRequestStatus;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface DonorBloodRequestRepository
        extends JpaRepository<DonorBloodRequest, Long> {

    // ==========================================
    // FIND BY BLOOD REQUEST
    // ==========================================

    List<DonorBloodRequest>
    findByBloodRequest_Id(
            Long bloodRequestId
    );


    // ==========================================
    // FIND BY BLOOD REQUEST + STATUS
    // ==========================================

    List<DonorBloodRequest>
    findByBloodRequest_IdAndStatus(
            Long bloodRequestId,
            DonorRequestStatus status
    );


    // ==========================================
    // FIND BY BLOOD REQUEST + RADIUS
    // ==========================================
    //
    // Used for:
    //
    // TEN_KM
    // THIRTY_KM
    //
    // ==========================================

    List<DonorBloodRequest>
    findByBloodRequest_IdAndRadiusLevel(
            Long bloodRequestId,
            DonorRequestRadius radiusLevel
    );


    // ==========================================
    // FIND BY BLOOD REQUEST + RADIUS + STATUS
    // ==========================================
    //
    // Used to check requests such as:
    //
    // TEN_KM + SENT
    // TEN_KM + ACCEPTED
    // THIRTY_KM + SENT
    // THIRTY_KM + ACCEPTED
    //
    // ==========================================

    List<DonorBloodRequest>
    findByBloodRequest_IdAndRadiusLevelAndStatus(
            Long bloodRequestId,
            DonorRequestRadius radiusLevel,
            DonorRequestStatus status
    );


    // ==========================================
    // FIND BY DONOR
    // ==========================================
    //
    // Used by the donor application to display
    // all blood requests received by a donor.
    //
    // ==========================================

    List<DonorBloodRequest>
    findByDonor_Id(
            Long donorId
    );


    // ==========================================
    // FIND BY DONOR + STATUS
    // ==========================================

    List<DonorBloodRequest>
    findByDonor_IdAndStatus(
            Long donorId,
            DonorRequestStatus status
    );


    // ==========================================
    // FIND SPECIFIC DONOR REQUEST
    // ==========================================
    //
    // Used when a donor accepts or rejects
    // a particular blood request.
    //
    // ==========================================

    Optional<DonorBloodRequest>
    findByBloodRequest_IdAndDonor_Id(
            Long bloodRequestId,
            Long donorId
    );


    // ==========================================
    // DUPLICATE REQUEST CHECK
    // ==========================================
    //
    // Prevents the same donor from receiving
    // the same blood request more than once.
    //
    // Important for:
    //
    // 10 KM → 30 KM escalation
    //
    // A donor contacted at 10 KM must not
    // receive the same request again at 30 KM.
    //
    // ==========================================

    boolean existsByBloodRequest_IdAndDonor_Id(
            Long bloodRequestId,
            Long donorId
    );


    // ==========================================
    // COUNT BY STATUS
    // ==========================================

    long countByBloodRequest_IdAndStatus(
            Long bloodRequestId,
            DonorRequestStatus status
    );


    // ==========================================
    // COUNT BY MULTIPLE STATUSES
    // ==========================================
    //
    // Useful for checking accepted/completed
    // donor responses.
    //
    // ==========================================

    long countByBloodRequest_IdAndStatusIn(
            Long bloodRequestId,
            List<DonorRequestStatus> statuses
    );


    // ==========================================
    // FIND ALL REQUESTS BY STATUS
    // ==========================================
    //
    // Used by the escalation process to find
    // SENT requests whose response deadline
    // may have expired.
    //
    // ==========================================

    List<DonorBloodRequest>
    findByStatus(
            DonorRequestStatus status
    );


    // ==========================================
    // CHECK WHETHER 30 KM SEARCH STARTED
    // ==========================================
    //
    // Prevents the same blood request from
    // being escalated to 30 KM repeatedly.
    //
    // ==========================================

    boolean existsByBloodRequest_IdAndRadiusLevel(
            Long bloodRequestId,
            DonorRequestRadius radiusLevel
    );


    // ==========================================
    // COUNT ACCEPTED DONORS BY RADIUS
    // ==========================================
    //
    // Useful for:
    //
    // TEN_KM accepted donors
    // THIRTY_KM accepted donors
    //
    // ==========================================

    long countByBloodRequest_IdAndRadiusLevelAndStatus(
            Long bloodRequestId,
            DonorRequestRadius radiusLevel,
            DonorRequestStatus status
    );
}