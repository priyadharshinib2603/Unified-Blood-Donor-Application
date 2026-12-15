package com.smartblood.backend.controller.admin;

import com.smartblood.backend.dto.admin.request.AdminAccountStatusRequest;
import com.smartblood.backend.dto.admin.request.UpdateUserRoleRequest;
import com.smartblood.backend.dto.admin.response.AdminUserListResponse;
import com.smartblood.backend.dto.admin.response.AdminUserResponse;
import com.smartblood.backend.enums.common.UserRole;
import com.smartblood.backend.service.admin.AdminUserService;

import jakarta.validation.Valid;

import lombok.RequiredArgsConstructor;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin/users")
@RequiredArgsConstructor
public class AdminUserController {

    private final AdminUserService adminUserService;


    // ==========================================================
    // GET ALL USERS
    // SEARCH + FILTER + PAGINATION
    // ==========================================================

    @GetMapping
    public ResponseEntity<AdminUserListResponse> getUsers(

            @RequestParam(required = false)
            String search,

            @RequestParam(required = false)
            UserRole role,

            @RequestParam(required = false)
            Boolean enabled,

            @RequestParam(defaultValue = "0")
            int page,

            @RequestParam(defaultValue = "10")
            int size
    ) {

        AdminUserListResponse response =
                adminUserService.getUsers(
                        search,
                        role,
                        enabled,
                        page,
                        size
                );

        return ResponseEntity.ok(response);
    }


    // ==========================================================
    // GET SINGLE USER
    // ==========================================================

    @GetMapping("/{userId}")
    public ResponseEntity<AdminUserResponse> getUser(
            @PathVariable Long userId
    ) {

        AdminUserResponse response =
                adminUserService.getUser(userId);

        return ResponseEntity.ok(response);
    }


    // ==========================================================
    // ENABLE / DISABLE USER
    // ==========================================================

    @PatchMapping("/{userId}/enabled")
    public ResponseEntity<AdminUserResponse> updateEnabledStatus(

            @PathVariable Long userId,

            @Valid
            @RequestBody
            AdminAccountStatusRequest request
    ) {

        AdminUserResponse response =
                adminUserService.updateEnabledStatus(
                        userId,
                        request.getEnabled()
                );

        return ResponseEntity.ok(response);
    }


    // ==========================================================
    // UPDATE USER ROLE
    // ==========================================================

    @PatchMapping("/{userId}/role")
    public ResponseEntity<AdminUserResponse> updateUserRole(

            @PathVariable Long userId,

            @Valid
            @RequestBody
            UpdateUserRoleRequest request
    ) {

        AdminUserResponse response =
                adminUserService.updateUserRole(
                        userId,
                        request
                );

        return ResponseEntity.ok(response);
    }
}