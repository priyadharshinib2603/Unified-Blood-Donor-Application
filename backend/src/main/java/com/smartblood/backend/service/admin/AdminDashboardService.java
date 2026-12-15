package com.smartblood.backend.service.admin;

import com.smartblood.backend.dto.admin.response.AdminDashboardResponse;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import com.smartblood.backend.repository.UserRepository;
import com.smartblood.backend.repository.donor.DonorRepository;
import com.smartblood.backend.repository.hospital.HospitalRepository;
import com.smartblood.backend.repository.bloodbank.BloodBankRepository;
import com.smartblood.backend.repository.bloodbank.BloodRequestRepository;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AdminDashboardService {

    // ==========================================================
    // REPOSITORIES
    // ==========================================================

    private final DonorRepository donorRepository;

    private final HospitalRepository hospitalRepository;

    private final BloodBankRepository bloodBankRepository;

    private final BloodRequestRepository bloodRequestRepository;

    private final UserRepository userRepository;


    // ==========================================================
    // ADMIN DASHBOARD
    // ==========================================================

    public AdminDashboardResponse getDashboard() {

        AdminDashboardResponse response =
                new AdminDashboardResponse();


        // ======================================================
        // DONOR STATISTICS
        // ======================================================

        response.setTotalDonors(
                donorRepository.count()
        );

        response.setActiveDonors(
                donorRepository.countByActive(true)
        );

        response.setEligibleDonors(
                donorRepository.countByEligible(true)
        );

        response.setAvailableDonors(
                donorRepository.countByAvailable(true)
        );


        // ======================================================
        // HOSPITAL STATISTICS
        // ======================================================

        response.setTotalHospitals(
                hospitalRepository.count()
        );

        response.setActiveHospitals(
                hospitalRepository.countByActive(true)
        );

        response.setPendingHospitalVerifications(
                hospitalRepository.countByVerificationStatus(
                        HospitalVerificationStatus.PENDING
                )
        );


        // ======================================================
        // BLOOD BANK STATISTICS
        // ======================================================

        response.setTotalBloodBanks(
                bloodBankRepository.count()
        );

        response.setActiveBloodBanks(
                bloodBankRepository.countByActive(true)
        );

        response.setPendingBloodBankVerifications(
                bloodBankRepository.countByVerificationStatus(
                        HospitalVerificationStatus.PENDING
                )
        );


        // ======================================================
        // BLOOD REQUEST STATISTICS
        // ======================================================

        response.setTotalBloodRequests(
                bloodRequestRepository.count()
        );

        response.setActiveBloodRequests(
                bloodRequestRepository.countByActive(true)
        );

        response.setPendingBloodRequests(
                bloodRequestRepository.countByStatusAndActive(
                        RequestStatus.PENDING,
                        true
                )
        );


        // ======================================================
        // EMERGENCY BLOOD REQUESTS
        // ======================================================
        //
        // The current backend does not have a separate
        // emergency-request entity/status implementation.
        //
        // Therefore this remains 0 for now rather than
        // changing the existing BloodRequest API.
        // ======================================================

        response.setEmergencyBloodRequests(0);


        // ======================================================
        // AI STATISTICS
        // ======================================================

        response.setAiProcessedRequests(
                bloodRequestRepository.countByAiProcessed(true)
        );

        response.setAiUnprocessedRequests(
                bloodRequestRepository.countByAiProcessed(false)
        );


        // ======================================================
        // SYSTEM SUMMARY
        // ======================================================

        response.setTotalRegisteredUsers(
                userRepository.count()
        );


        // ======================================================
        // RETURN DASHBOARD
        // ======================================================

        return response;
    }
}