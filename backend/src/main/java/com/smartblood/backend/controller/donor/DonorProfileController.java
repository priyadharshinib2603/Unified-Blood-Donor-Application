package com.smartblood.backend.controller.donor;

import com.smartblood.backend.dto.donor.request.AvailabilityUpdateRequest;
import com.smartblood.backend.dto.donor.request.UpdateDonorRequest;
import com.smartblood.backend.dto.donor.response.DonorProfileResponse;
import com.smartblood.backend.service.donor.DonorProfileService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/donors/profile")
@RequiredArgsConstructor
public class DonorProfileController {

    private final DonorProfileService donorProfileService;

    // =========================
    // Get Logged-in Donor Profile
    // =========================
    @GetMapping
    public ResponseEntity<DonorProfileResponse> getProfile() {

        return ResponseEntity.ok(
                donorProfileService.getLoggedInDonorProfile()
        );
    }

    // =========================
    // Update Logged-in Donor Profile
    // =========================
    @PutMapping
    public ResponseEntity<DonorProfileResponse> updateProfile(
            @Valid @RequestBody UpdateDonorRequest request) {

        System.out.println("==========================================");
        System.out.println("UPDATE PROFILE CONTROLLER REACHED");
        System.out.println("Request: " + request);
        System.out.println("==========================================");

        return ResponseEntity.ok(
                donorProfileService.updateLoggedInDonorProfile(request)
        );
    }

    // =========================
    // Update Donor Availability
    // =========================
    @PatchMapping("/availability")
    public ResponseEntity<DonorProfileResponse> updateAvailability(
            @Valid @RequestBody AvailabilityUpdateRequest request) {

        return ResponseEntity.ok(
                donorProfileService.updateAvailability(request)
        );
    }
}