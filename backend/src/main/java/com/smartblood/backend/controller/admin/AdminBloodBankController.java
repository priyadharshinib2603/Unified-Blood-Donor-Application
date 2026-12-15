package com.smartblood.backend.controller.admin;

import com.smartblood.backend.dto.admin.request.AdminBloodBankUpdateRequest;
import com.smartblood.backend.dto.admin.response.AdminBloodBankListResponse;
import com.smartblood.backend.dto.admin.response.AdminBloodBankResponse;
import com.smartblood.backend.enums.bloodbank.BloodBankStatus;
import com.smartblood.backend.enums.bloodbank.BloodBankType;
import com.smartblood.backend.enums.hospital.HospitalVerificationStatus;
import com.smartblood.backend.service.admin.AdminBloodBankService;
import com.smartblood.backend.dto.admin.request.AdminBloodBankActiveRequest;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin/blood-banks")
@RequiredArgsConstructor
public class AdminBloodBankController {

    private final AdminBloodBankService adminBloodBankService;


    // ==========================================================
    // GET ALL BLOOD BANKS
    // SEARCH + FILTER + PAGINATION
    // ==========================================================

    @GetMapping
    public ResponseEntity<AdminBloodBankListResponse> getBloodBanks(

            @RequestParam(required = false)
            String search,

            @RequestParam(required = false)
            BloodBankType bloodBankType,

            @RequestParam(required = false)
            BloodBankStatus bloodBankStatus,

            @RequestParam(required = false)
            HospitalVerificationStatus verificationStatus,

            @RequestParam(required = false)
            Boolean active,

            @RequestParam(defaultValue = "0")
            int page,

            @RequestParam(defaultValue = "10")
            int size
    ) {

        return ResponseEntity.ok(
                adminBloodBankService.getBloodBanks(
                        search,
                        bloodBankType,
                        bloodBankStatus,
                        verificationStatus,
                        active,
                        page,
                        size
                )
        );
    }


    // ==========================================================
    // GET SINGLE BLOOD BANK
    // ==========================================================

    @GetMapping("/{bloodBankId}")
    public ResponseEntity<AdminBloodBankResponse> getBloodBank(

            @PathVariable
            Long bloodBankId
    ) {

        return ResponseEntity.ok(
                adminBloodBankService.getBloodBank(
                        bloodBankId
                )
        );
    }


    // ==========================================================
    // UPDATE BLOOD BANK
    // ==========================================================

    @PutMapping("/{bloodBankId}")
    public ResponseEntity<AdminBloodBankResponse> updateBloodBank(

            @PathVariable
            Long bloodBankId,

            @Valid
            @RequestBody
            AdminBloodBankUpdateRequest request
    ) {

        return ResponseEntity.ok(
                adminBloodBankService.updateBloodBank(
                        bloodBankId,
                        request
                )
        );
    }


    // ==========================================================
    // ACTIVATE / DEACTIVATE BLOOD BANK
    // ==========================================================
    @PatchMapping("/{bloodBankId}/active")
    public ResponseEntity<AdminBloodBankResponse> updateActiveStatus(

            @PathVariable Long bloodBankId,

            @Valid
            @RequestBody
            AdminBloodBankActiveRequest request
    ) {

        AdminBloodBankResponse response =
                adminBloodBankService.updateActiveStatus(
                        bloodBankId,
                        request
                );

        return ResponseEntity.ok(response);
    }
}