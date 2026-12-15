package com.smartblood.backend.repository.admin;

import com.smartblood.backend.entity.bloodbank.BloodBank;
import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface AdminBloodBankRepository
        extends JpaRepository<BloodBank, Long> {

    // ==========================================
    // ADMIN BLOOD BANK SEARCH
    // ==========================================

    @Query("""
        SELECT b
        FROM BloodBank b
        WHERE
            (
                :search IS NULL
                OR :search = ''
                OR LOWER(b.bloodBankName)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(b.email)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(b.phoneNumber)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(b.city)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(b.district)
                    LIKE LOWER(CONCAT('%', :search, '%'))
            )
            AND (
                :bloodBankType IS NULL
                OR b.bloodBankType = :bloodBankType
            )
            AND (
                :bloodBankStatus IS NULL
                OR b.bloodBankStatus = :bloodBankStatus
            )
            AND (
                :verificationStatus IS NULL
                OR b.verificationStatus = :verificationStatus
            )
            AND (
                :active IS NULL
                OR b.active = :active
            )
        """)
    Page<BloodBank> searchBloodBanks(

            @Param("search")
            String search,

            @Param("bloodBankType")
            BloodBankType bloodBankType,

            @Param("bloodBankStatus")
            BloodBankStatus bloodBankStatus,

            @Param("verificationStatus")
            HospitalVerificationStatus verificationStatus,

            @Param("active")
            Boolean active,

            Pageable pageable
    );
}