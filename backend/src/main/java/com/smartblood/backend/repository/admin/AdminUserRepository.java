package com.smartblood.backend.repository.admin;

import com.smartblood.backend.entity.User;
import com.smartblood.backend.enums.common.UserRole;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface AdminUserRepository
        extends JpaRepository<User, Long> {

    // ==========================================================
    // ADMIN USER SEARCH + FILTER + PAGINATION
    // ==========================================================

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
            AND (
                :role IS NULL
                OR u.role = :role
            )
            AND (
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


    // ==========================================================
    // USER STATISTICS
    // ==========================================================

    long countByEnabled(Boolean enabled);

    long countByRole(UserRole role);

    long countByRoleAndEnabled(
            UserRole role,
            Boolean enabled
    );
}