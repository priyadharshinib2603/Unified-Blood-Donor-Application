package com.smartblood.backend.repository.admin;

import com.smartblood.backend.entity.hospital.Hospital;
import com.smartblood.backend.enums.hospital.HospitalStatus;
import com.smartblood.backend.enums.hospital.HospitalType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface AdminHospitalRepository
        extends JpaRepository<Hospital, Long> {

    // ==========================================
    // Search + Filter Hospitals
    // ==========================================

    @Query("""
        SELECT h
        FROM Hospital h
        WHERE
            (:search IS NULL OR :search = ''
                OR LOWER(h.hospitalName) LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(h.email) LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(h.city) LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(h.district) LIKE LOWER(CONCAT('%', :search, '%')))
        AND
            (:hospitalType IS NULL
                OR h.hospitalType = :hospitalType)
        AND
            (:hospitalStatus IS NULL
                OR h.hospitalStatus = :hospitalStatus)
        AND
            (:verificationStatus IS NULL
                OR h.verificationStatus = :verificationStatus)
        AND
            (:active IS NULL
                OR h.active = :active)
        """)
    Page<Hospital> searchHospitals(
            @Param("search")
            String search,

            @Param("hospitalType")
            HospitalType hospitalType,

            @Param("hospitalStatus")
            HospitalStatus hospitalStatus,

            @Param("verificationStatus")
            HospitalVerificationStatus verificationStatus,

            @Param("active")
            Boolean active,

            Pageable pageable
    );
}