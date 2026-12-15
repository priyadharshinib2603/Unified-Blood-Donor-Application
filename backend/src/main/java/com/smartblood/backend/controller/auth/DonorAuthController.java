package com.smartblood.backend.controller.auth;

import com.smartblood.backend.dto.donor.request.DonorRegisterRequest;
import com.smartblood.backend.dto.donor.response.DonorRegisterResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import com.smartblood.backend.service.auth.DonorAuthService;
@RestController
@RequestMapping("/api/donors")
@RequiredArgsConstructor
public class DonorAuthController {

    private final DonorAuthService donorAuthService;

    @PostMapping("/register")
    public ResponseEntity<DonorRegisterResponse> registerDonor(
            @Valid @RequestBody DonorRegisterRequest request
    ) {

        DonorRegisterResponse response =
                donorAuthService.registerDonor(request);

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(response);
    }
}