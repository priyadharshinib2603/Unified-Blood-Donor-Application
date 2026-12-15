package com.smartblood.backend.service.admin;

import com.smartblood.backend.dto.admin.request.UpdateUserRoleRequest;
import com.smartblood.backend.dto.admin.response.AdminUserListResponse;
import com.smartblood.backend.dto.admin.response.AdminUserResponse;
import com.smartblood.backend.entity.User;
import com.smartblood.backend.enums.common.UserRole;
import com.smartblood.backend.repository.UserRepository;

import lombok.RequiredArgsConstructor;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AdminUserService {

    private final UserRepository userRepository;


    // ==========================================================
    // GET ALL USERS
    // SEARCH + FILTER + PAGINATION
    // ==========================================================

    public AdminUserListResponse getUsers(
            String search,
            UserRole role,
            Boolean enabled,
            int page,
            int size
    ) {

        Pageable pageable =
                PageRequest.of(page, size);

        // ------------------------------------------------------
        // SEARCH + ROLE + ENABLED FILTER
        // ------------------------------------------------------

        Page<User> userPage =
                userRepository.searchUsers(
                        search,
                        role,
                        enabled,
                        pageable
                );

        // ------------------------------------------------------
        // CONVERT USER -> RESPONSE
        // ------------------------------------------------------

        var users =
                userPage.getContent()
                        .stream()
                        .map(this::mapToResponse)
                        .toList();

        // ------------------------------------------------------
        // RESPONSE
        // ------------------------------------------------------

        return new AdminUserListResponse(

                users,

                userPage.getNumber(),

                userPage.getTotalPages(),

                userPage.getTotalElements(),

                userPage.hasNext(),

                userPage.hasPrevious()
        );
    }


    // ==========================================================
    // GET SINGLE USER
    // ==========================================================

    public AdminUserResponse getUser(
            Long userId
    ) {

        User user =
                userRepository.findById(userId)
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "User not found"
                                )
                        );

        return mapToResponse(user);
    }


    // ==========================================================
    // UPDATE USER ENABLED STATUS
    // ==========================================================

    public AdminUserResponse updateEnabledStatus(
            Long userId,
            Boolean enabled
    ) {

        User user =
                userRepository.findById(userId)
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "User not found"
                                )
                        );

        user.setEnabled(enabled);

        User savedUser =
                userRepository.save(user);

        return mapToResponse(savedUser);
    }


    // ==========================================================
    // UPDATE USER ROLE
    // ==========================================================

    public AdminUserResponse updateUserRole(
            Long userId,
            UpdateUserRoleRequest request
    ) {

        User user =
                userRepository.findById(userId)
                        .orElseThrow(() ->
                                new RuntimeException(
                                        "User not found"
                                )
                        );

        user.setRole(
                request.getRole()
        );

        User savedUser =
                userRepository.save(user);

        return mapToResponse(savedUser);
    }


    // ==========================================================
    // MAP ENTITY -> RESPONSE
    // ==========================================================

    private AdminUserResponse mapToResponse(
            User user
    ) {

        return new AdminUserResponse(

                user.getId(),

                user.getEmail(),

                user.getRole(),

                user.getEnabled(),

                user.getCreatedAt(),

                user.getUpdatedAt()
        );
    }
}