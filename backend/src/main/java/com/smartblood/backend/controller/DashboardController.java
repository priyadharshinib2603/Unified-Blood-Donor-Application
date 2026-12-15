package com.smartblood.backend.controller;

import com.smartblood.backend.dto.dashboard.DashboardDTO;
import com.smartblood.backend.service.dashboard.DashboardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/dashboard")
public class DashboardController {

    @Autowired
    private DashboardService dashboardService;

    @GetMapping
    public DashboardDTO getDashboard() {

        return dashboardService.getDashboardSummary();
    }
}