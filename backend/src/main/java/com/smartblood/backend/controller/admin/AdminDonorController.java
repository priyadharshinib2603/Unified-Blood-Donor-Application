package com.smartblood.backend.controller.admin;

import com.smartblood.backend.dto.admin.request.AdminDonorAccountStatusRequest;
import com.smartblood.backend.dto.admin.request.AdminDonorActiveRequest;
import com.smartblood.backend.dto.admin.request.AdminDonorAiRequest;
import com.smartblood.backend.dto.admin.request.AdminDonorUpdateRequest;
import com.smartblood.backend.dto.admin.response.AdminDonorListResponse;
import com.smartblood.backend.dto.admin.response.AdminDonorResponse;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.service.admin.AdminDonorService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin/donors")
@RequiredArgsConstructor
public class AdminDonorController {

    // ==========================================================
    // SERVICE
    // ==========================================================

    private final AdminDonorService adminDonorService;


    // ==========================================================
    // GET ALL / SEARCH / FILTER DONORS
    // ==========================================================

    @GetMapping
    public ResponseEntity<AdminDonorListResponse> getDonors(

            @RequestParam(required = false)
            String search,

            @RequestParam(required = false)
            BloodGroup bloodGroup,

            @RequestParam(required = false)
            Boolean eligible,

            @RequestParam(required = false)
            Boolean available,

            @RequestParam(required = false)
            Boolean active,

            @RequestParam(defaultValue = "0")
            int page,

            @RequestParam(defaultValue = "10")
            int size
    ) {

        return ResponseEntity.ok(
                adminDonorService.getDonors(
                        search,
                        bloodGroup,
                        eligible,
                        available,
                        active,
                        page,
                        size
                )
        );
    }


    // ==========================================================
    // GET DONOR BY ID
    // ==========================================================

    @GetMapping("/{donorId}")
    public ResponseEntity<AdminDonorResponse> getDonorById(
            @PathVariable Long donorId
    ) {

        return ResponseEntity.ok(
                adminDonorService.getDonorById(
                        donorId
                )
        );
    }


    // ==========================================================
    // UPDATE DONOR
    // ==========================================================

    @PutMapping("/{donorId}")
    public ResponseEntity<AdminDonorResponse> updateDonor(

            @PathVariable Long donorId,

            @Valid
            @RequestBody AdminDonorUpdateRequest request
    ) {

        return ResponseEntity.ok(
                adminDonorService.updateDonor(
                        donorId,
                        request
                )
        );
    }


    // ==========================================================
    // UPDATE ACCOUNT STATUS
    // ==========================================================
    //
    // User.enabled
    //
    // true  → donor can login
    // false → donor cannot login
    //
    // ==========================================================

    @PatchMapping("/{donorId}/account-status")
    public ResponseEntity<AdminDonorResponse> updateAccountStatus(

            @PathVariable Long donorId,

            @Valid
            @RequestBody AdminDonorAccountStatusRequest request
    ) {

        return ResponseEntity.ok(
                adminDonorService.updateAccountStatus(
                        donorId,
                        request
                )
        );
    }


    // ==========================================================
    // UPDATE DONOR ACTIVE STATUS
    // ==========================================================
    //
    // Donor.active
    //
    // true  → active donor
    // false → deactivated donor
    //
    // ==========================================================

    @PatchMapping("/{donorId}/active")
    public ResponseEntity<AdminDonorResponse> updateActiveStatus(

            @PathVariable Long donorId,

            @Valid
            @RequestBody AdminDonorActiveRequest request
    ) {

        return ResponseEntity.ok(
                adminDonorService.updateActiveStatus(
                        donorId,
                        request
                )
        );
    }


    // ==========================================================
    // UPDATE AI STATUS
    // ==========================================================
    //
    // Donor.aiEnabled
    //
    // true  → donor can be recommended by AI
    // false → donor excluded from AI recommendations
    //
    // ==========================================================

    @PatchMapping("/{donorId}/ai")
    public ResponseEntity<AdminDonorResponse> updateAiStatus(

            @PathVariable Long donorId,

            @Valid
            @RequestBody AdminDonorAiRequest request
    ) {

        return ResponseEntity.ok(
                adminDonorService.updateAiStatus(
                        donorId,
                        request
                )
        );
    }
}