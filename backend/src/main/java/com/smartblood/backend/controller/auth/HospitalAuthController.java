package com.smartblood.backend.controller.auth;

import com.smartblood.backend.dto.hospital.request.HospitalRegisterRequest;
import com.smartblood.backend.dto.hospital.response.HospitalRegisterResponse;
import com.smartblood.backend.service.auth.HospitalAuthService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/hospital/auth")
@RequiredArgsConstructor
@CrossOrigin(origins = "*")
public class HospitalAuthController {

    private final HospitalAuthService hospitalAuthService;

    // ==========================================
    // Hospital Registration
    // ==========================================

    @PostMapping("/register")
    public ResponseEntity<HospitalRegisterResponse> registerHospital(
            @Valid @RequestBody HospitalRegisterRequest request) {

        HospitalRegisterResponse response =
                hospitalAuthService.registerHospital(request);

        return ResponseEntity.status(HttpStatus.CREATED)
                .body(response);
    }
}