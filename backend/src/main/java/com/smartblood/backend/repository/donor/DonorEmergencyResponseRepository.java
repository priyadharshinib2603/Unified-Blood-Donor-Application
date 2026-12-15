package com.smartblood.backend.repository.donor;

import com.smartblood.backend.entity.donor.DonorEmergencyResponse;
import com.smartblood.backend.entity.donor.EmergencyResponseStatus;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface DonorEmergencyResponseRepository
        extends JpaRepository<DonorEmergencyResponse, Long> {

    // ==========================================================
    // FIND RESPONSE BY DONOR + BLOOD REQUEST
    // ==========================================================
    //
    // Used to prevent the same donor from responding to the
    // same emergency request more than once.
    //
    // ==========================================================

    Optional<DonorEmergencyResponse>
    findByDonor_IdAndBloodRequest_Id(
            Long donorId,
            Long bloodRequestId
    );


    // ==========================================================
    // CHECK EXISTING RESPONSE
    // ==========================================================

    boolean existsByDonor_IdAndBloodRequest_Id(
            Long donorId,
            Long bloodRequestId
    );


    // ==========================================================
    // GET ALL RESPONSES BY DONOR
    // ==========================================================

    List<DonorEmergencyResponse>
    findByDonor_Id(
            Long donorId
    );


    // ==========================================================
    // GET RESPONSES BY DONOR + STATUS
    // ==========================================================

    List<DonorEmergencyResponse>
    findByDonor_IdAndResponseStatus(
            Long donorId,
            EmergencyResponseStatus responseStatus
    );


    // ==========================================================
    // GET ALL RESPONSES FOR BLOOD REQUEST
    // ==========================================================

    List<DonorEmergencyResponse>
    findByBloodRequest_Id(
            Long bloodRequestId
    );


    // ==========================================================
    // GET RESPONSES FOR REQUEST BY STATUS
    // ==========================================================

    List<DonorEmergencyResponse>
    findByBloodRequest_IdAndResponseStatus(
            Long bloodRequestId,
            EmergencyResponseStatus responseStatus
    );


    // ==========================================================
    // COUNT DONOR RESPONSES
    // ==========================================================

    long countByDonor_Id(
            Long donorId
    );


    // ==========================================================
    // COUNT RESPONSES FOR REQUEST
    // ==========================================================

    long countByBloodRequest_Id(
            Long bloodRequestId
    );


    // ==========================================================
    // COUNT RESPONSES BY STATUS
    // ==========================================================

    long countByBloodRequest_IdAndResponseStatus(
            Long bloodRequestId,
            EmergencyResponseStatus responseStatus
    );
}