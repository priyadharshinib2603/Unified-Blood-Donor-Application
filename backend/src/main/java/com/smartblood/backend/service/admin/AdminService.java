package com.smartblood.backend.service.admin;

import com.smartblood.backend.dto.admin.response.AdminDashboardResponse;

import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import com.smartblood.backend.repository.UserRepository;
import com.smartblood.backend.repository.donor.DonorRepository;
import com.smartblood.backend.repository.hospital.HospitalRepository;
import com.smartblood.backend.repository.bloodbank.BloodBankRepository;
import com.smartblood.backend.repository.bloodbank.BloodRequestRepository;

import org.springframework.stereotype.Service;


@Service
public class AdminService {

    // ==========================================================
    // REPOSITORIES
    // ==========================================================

    private final UserRepository userRepository;

    private final DonorRepository donorRepository;

    private final HospitalRepository hospitalRepository;

    private final BloodBankRepository bloodBankRepository;

    private final BloodRequestRepository bloodRequestRepository;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public AdminService(
            UserRepository userRepository,
            DonorRepository donorRepository,
            HospitalRepository hospitalRepository,
            BloodBankRepository bloodBankRepository,
            BloodRequestRepository bloodRequestRepository
    ) {

        this.userRepository =
                userRepository;

        this.donorRepository =
                donorRepository;

        this.hospitalRepository =
                hospitalRepository;

        this.bloodBankRepository =
                bloodBankRepository;

        this.bloodRequestRepository =
                bloodRequestRepository;
    }


    // ==========================================================
    // ADMIN DASHBOARD
    // ==========================================================

    public AdminDashboardResponse getDashboard() {

        // ======================================================
        // DONOR STATISTICS
        // ======================================================

        long totalDonors =
                donorRepository.count();

        long activeDonors =
                donorRepository.countByActive(true);

        long eligibleDonors =
                donorRepository.countByEligible(true);

        long availableDonors =
                donorRepository.countByAvailable(true);


        // ======================================================
        // HOSPITAL STATISTICS
        // ======================================================

        long totalHospitals =
                hospitalRepository.count();

        long activeHospitals =
                hospitalRepository.countByActive(true);

        long pendingHospitalVerifications =
                hospitalRepository.countByVerificationStatus(
                        HospitalVerificationStatus.PENDING
                );


        // ======================================================
        // BLOOD BANK STATISTICS
        // ======================================================

        long totalBloodBanks =
                bloodBankRepository.count();

        long activeBloodBanks =
                bloodBankRepository.countByBloodBankStatus(
                        BloodBankStatus.ACTIVE
                );

        long pendingBloodBankVerifications =
                bloodBankRepository.countByVerificationStatus(
                        HospitalVerificationStatus.PENDING
                );


        // ======================================================
        // BLOOD REQUEST STATISTICS
        // ======================================================

        long totalBloodRequests =
                bloodRequestRepository.count();

        long pendingBloodRequests =
                bloodRequestRepository.countByStatus(
                        RequestStatus.PENDING
                );


        // ======================================================
        // ACTIVE BLOOD REQUESTS
        // ======================================================

        long completedBloodRequests =
                bloodRequestRepository.countByStatus(
                        RequestStatus.COMPLETED
                );

        long rejectedBloodRequests =
                bloodRequestRepository.countByStatus(
                        RequestStatus.REJECTED
                );

        long cancelledBloodRequests =
                bloodRequestRepository.countByStatus(
                        RequestStatus.CANCELLED
                );

        long expiredBloodRequests =
                bloodRequestRepository.countByStatus(
                        RequestStatus.EXPIRED
                );

        long activeBloodRequests =
                totalBloodRequests
                        - completedBloodRequests
                        - rejectedBloodRequests
                        - cancelledBloodRequests
                        - expiredBloodRequests;


        // ======================================================
        // EMERGENCY BLOOD REQUESTS
        // ======================================================

        long emergencyBloodRequests = 0;


        // ======================================================
        // AI STATISTICS
        // ======================================================

        long aiProcessedRequests =
                bloodRequestRepository.countByAiProcessed(true);

        long aiUnprocessedRequests =
                bloodRequestRepository.countByAiProcessed(false);


        // ======================================================
        // SYSTEM SUMMARY
        // ======================================================

        long totalRegisteredUsers =
                userRepository.count();


        // ======================================================
        // BUILD RESPONSE
        // ======================================================

        return new AdminDashboardResponse(

                // ------------------------------------------
                // DONORS
                // ------------------------------------------

                totalDonors,
                activeDonors,
                eligibleDonors,
                availableDonors,


                // ------------------------------------------
                // HOSPITALS
                // ------------------------------------------

                totalHospitals,
                activeHospitals,
                pendingHospitalVerifications,


                // ------------------------------------------
                // BLOOD BANKS
                // ------------------------------------------

                totalBloodBanks,
                activeBloodBanks,
                pendingBloodBankVerifications,


                // ------------------------------------------
                // BLOOD REQUESTS
                // ------------------------------------------

                totalBloodRequests,
                activeBloodRequests,
                pendingBloodRequests,
                emergencyBloodRequests,


                // ------------------------------------------
                // AI
                // ------------------------------------------

                aiProcessedRequests,
                aiUnprocessedRequests,


                // ------------------------------------------
                // SYSTEM
                // ------------------------------------------

                totalRegisteredUsers
        );
    }
}