package com.smartblood.backend.controller.admin;

import com.smartblood.backend.dto.admin.response.AdminDashboardResponse;
import com.smartblood.backend.service.admin.AdminDashboardService;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;


@RestController
@RequestMapping("/api/admin")
public class AdminController {

    // ==========================================================
    // ADMIN DASHBOARD SERVICE
    // ==========================================================

    private final AdminDashboardService adminDashboardService;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public AdminController(
            AdminDashboardService adminDashboardService
    ) {

        this.adminDashboardService =
                adminDashboardService;
    }


    // ==========================================================
    // ADMIN DASHBOARD
    // ==========================================================

    @GetMapping("/dashboard")
    public ResponseEntity<AdminDashboardResponse> getDashboard() {

        AdminDashboardResponse response =
                adminDashboardService.getDashboard();

        return ResponseEntity.ok(response);
    }
}