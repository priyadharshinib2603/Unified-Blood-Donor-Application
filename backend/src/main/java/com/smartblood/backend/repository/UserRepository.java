package com.smartblood.backend.repository;

import com.smartblood.backend.entity.User;
import com.smartblood.backend.enums.common.UserRole;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface UserRepository
        extends JpaRepository<User, Long> {

    // ==========================================
    // FIND BY EMAIL
    // ==========================================

    Optional<User> findByEmail(
            String email
    );


    // ==========================================
    // CHECK EMAIL
    // ==========================================

    boolean existsByEmail(
            String email
    );


    // ==========================================
    // ADMIN USER SEARCH + FILTER
    // ==========================================

    @Query("""
        SELECT u
        FROM User u
        WHERE
            (
                :search IS NULL
                OR :search = ''
                OR LOWER(u.email)
                    LIKE LOWER(CONCAT('%', :search, '%'))
            )
        AND
            (
                :role IS NULL
                OR u.role = :role
            )
        AND
            (
                :enabled IS NULL
                OR u.enabled = :enabled
            )
        """)
    Page<User> searchUsers(

            @Param("search")
            String search,

            @Param("role")
            UserRole role,

            @Param("enabled")
            Boolean enabled,

            Pageable pageable
    );


    // ==========================================
    // COUNT BY ROLE
    // ==========================================

    long countByRole(
            UserRole role
    );


    // ==========================================
    // COUNT BY ENABLED STATUS
    // ==========================================

    long countByEnabled(
            Boolean enabled
    );


    // ==========================================
    // COUNT BY ROLE + ENABLED STATUS
    // ==========================================

    long countByRoleAndEnabled(
            UserRole role,
            Boolean enabled
    );
}