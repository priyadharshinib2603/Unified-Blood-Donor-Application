package com.smartblood.backend.service.dashboard;

import com.smartblood.backend.dto.dashboard.DashboardDTO;
import com.smartblood.backend.repository.bloodbank.BloodBankRepository;
import com.smartblood.backend.repository.bloodbank.BloodInventoryRepository;
import com.smartblood.backend.repository.bloodbank.BloodRequestRepository;
import com.smartblood.backend.repository.donor.DonorRepository;
import com.smartblood.backend.repository.hospital.HospitalRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.smartblood.backend.enums.common.RequestStatus;
@Service
public class DashboardService {

    @Autowired
    private DonorRepository donorRepository;

    @Autowired
    private HospitalRepository hospitalRepository;

    @Autowired
    private BloodBankRepository bloodBankRepository;

    @Autowired
    private BloodRequestRepository bloodRequestRepository;

    @Autowired
    private BloodInventoryRepository bloodInventoryRepository;

    public DashboardDTO getDashboardSummary() {

        DashboardDTO dashboard = new DashboardDTO();

        // Donor Statistics
        dashboard.setTotalDonors(donorRepository.count());
        dashboard.setEligibleDonors(
                donorRepository.countByEligible(true)
        );

        // Hospital Statistics
        dashboard.setTotalHospitals(
                hospitalRepository.count()
        );

        // Blood Bank Statistics
        dashboard.setTotalBloodBanks(
                bloodBankRepository.count()
        );

        // Blood Request Statistics
        dashboard.setTotalRequests(
                bloodRequestRepository.count()
        );

        // We'll implement these once we add request status
        dashboard.setPendingRequests(
                bloodRequestRepository.countByStatus(RequestStatus.PENDING)
        );

        dashboard.setFulfilledRequests(
                bloodRequestRepository.countByStatus(RequestStatus.FULFILLED)
        );

        // Inventory Statistics
        dashboard.setTotalInventoryRecords(
                bloodInventoryRepository.count()
        );

        Integer totalUnits =
                bloodInventoryRepository.getTotalAvailableUnits();
        dashboard.setTotalBloodUnits(
                totalUnits == null ? 0 : totalUnits
        );
        dashboard.setCompletedRequests(
                bloodRequestRepository.countByStatus(RequestStatus.COMPLETED)
        );

        return dashboard;
    }
}