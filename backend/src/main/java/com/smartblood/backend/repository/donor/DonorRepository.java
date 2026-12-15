package com.smartblood.backend.repository.donor;

import com.smartblood.backend.entity.User;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.enums.donor.BloodGroup;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface DonorRepository
        extends JpaRepository<Donor, Long> {

    // ==========================================
    // FIND BY ID
    // ==========================================

    Optional<Donor> findByIdAndActive(
            Long id,
            Boolean active
    );


    // ==========================================
    // SEARCH BY BASIC INFORMATION
    // ==========================================

    Optional<Donor> findByEmail(
            String email
    );


    Optional<Donor> findByEmailAndActive(
            String email,
            Boolean active
    );


    // ==========================================
    // FIND DONOR BY USER
    // ==========================================

    /**
     * Finds a donor using the associated
     * authentication User entity.
     */
    Optional<Donor> findByUser(
            User user
    );


    // ==========================================
    // FIND ACTIVE DONOR BY USER EMAIL
    // ==========================================
    //
    // Authentication flow:
    //
    // JWT
    //   ↓
    // authentication.getName()
    //   ↓
    // User.email
    //   ↓
    // Donor.user.email
    //   ↓
    // Donor
    //
    // Used by:
    //
    // 1. GET MY REQUESTS
    // 2. ACCEPT REQUEST
    // 3. REJECT REQUEST
    //
    // ==========================================

    Optional<Donor> findByUser_EmailAndActive(
            String email,
            Boolean active
    );


    // ==========================================
    // EMAIL VALIDATION
    // ==========================================

    boolean existsByEmail(
            String email
    );


    // ==========================================
    // PHONE NUMBER
    // ==========================================

    Optional<Donor> findByPhoneNumber(
            String phoneNumber
    );


    boolean existsByPhoneNumber(
            String phoneNumber
    );


    // ==========================================
    // SEARCH BY BLOOD GROUP
    // ==========================================

    List<Donor> findByBloodGroup(
            BloodGroup bloodGroup
    );


    // ==========================================
    // SEARCH BY CITY
    // ==========================================

    List<Donor> findByCity(
            String city
    );


    // ==========================================
    // ELIGIBILITY
    // ==========================================

    List<Donor> findByEligible(
            Boolean eligible
    );


    List<Donor> findByEligibleAndAvailable(
            Boolean eligible,
            Boolean available
    );


    // ==========================================
    // BLOOD GROUP + ELIGIBILITY
    // ==========================================

    List<Donor> findByBloodGroupAndEligible(
            BloodGroup bloodGroup,
            Boolean eligible
    );


    List<Donor> findByBloodGroupAndCityAndEligible(
            BloodGroup bloodGroup,
            String city,
            Boolean eligible
    );


    List<Donor> findByBloodGroupAndEligibleAndAvailable(
            BloodGroup bloodGroup,
            Boolean eligible,
            Boolean available
    );


    // ==========================================
    // ACTIVE DONORS
    // ==========================================

    List<Donor> findByActive(
            Boolean active
    );


    List<Donor> findByActiveAndEligible(
            Boolean active,
            Boolean eligible
    );


    // ==========================================
    // ACTIVE + ELIGIBLE + AVAILABLE DONORS
    // ==========================================
    //
    // Used by:
    //
    // 1. AI donor recommendation
    // 2. 10 KM donor search
    // 3. 30 KM donor escalation
    //
    // ==========================================

    List<Donor> findByActiveAndEligibleAndAvailable(
            Boolean active,
            Boolean eligible,
            Boolean available
    );


    // ==========================================
    // DASHBOARD STATISTICS
    // ==========================================

    long countByEligible(
            boolean eligible
    );


    long countByAvailable(
            boolean available
    );


    long countByActive(
            boolean active
    );


    long countByBloodGroup(
            BloodGroup bloodGroup
    );
    // ==========================================
    // ADMIN DONOR SEARCH + FILTER + PAGINATION
    // ==========================================
    //
    // Supports:
    //
    // 1. Search by donor name
    // 2. Search by donor email
    // 3. Search by phone number
    // 4. Filter by blood group
    // 5. Filter by eligibility
    // 6. Filter by availability
    // 7. Filter by active status
    //
    // Pagination is handled using Pageable.
    //
    // ==========================================

    @Query("""
        SELECT d
        FROM Donor d
        WHERE
            (
                :search IS NULL
                OR :search = ''
                OR LOWER(d.fullName)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR LOWER(d.email)
                    LIKE LOWER(CONCAT('%', :search, '%'))
                OR d.phoneNumber
                    LIKE CONCAT('%', :search, '%')
            )
        AND
            (
                :bloodGroup IS NULL
                OR d.bloodGroup = :bloodGroup
            )
        AND
            (
                :eligible IS NULL
                OR d.eligible = :eligible
            )
        AND
            (
                :available IS NULL
                OR d.available = :available
            )
        AND
            (
                :active IS NULL
                OR d.active = :active
            )
        """)
    Page<Donor> searchAdminDonors(

            @Param("search")
            String search,

            @Param("bloodGroup")
            BloodGroup bloodGroup,

            @Param("eligible")
            Boolean eligible,

            @Param("available")
            Boolean available,

            @Param("active")
            Boolean active,

            Pageable pageable
    );
}