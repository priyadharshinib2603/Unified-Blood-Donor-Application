package com.smartblood.backend.controller.auth;

import com.smartblood.backend.dto.auth.ForgotPasswordRequest;
import com.smartblood.backend.dto.auth.ForgotPasswordResponse;
import com.smartblood.backend.dto.auth.LoginRequest;
import com.smartblood.backend.dto.auth.LoginResponse;
import com.smartblood.backend.dto.auth.VerifyOtpRequest;
import com.smartblood.backend.service.auth.AuthService;

import jakarta.validation.Valid;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    // ==========================================
    // LOGIN
    // ==========================================

    @PostMapping("/login")
    public ResponseEntity<LoginResponse> login(
            @Valid @RequestBody LoginRequest request) {

        LoginResponse response =
                authService.login(request);

        return ResponseEntity.ok(response);
    }

    // ==========================================
    // FORGOT PASSWORD - SEND OTP
    // ==========================================

    @PostMapping("/forgot-password")
    public ResponseEntity<ForgotPasswordResponse> forgotPassword(
            @Valid @RequestBody ForgotPasswordRequest request) {

        ForgotPasswordResponse response =
                authService.sendForgotPasswordOtp(
                        request.getEmail()
                );

        return ResponseEntity.ok(response);
    }

    // ==========================================
    // FORGOT PASSWORD - VERIFY OTP
    // ==========================================

    @PostMapping("/forgot-password/verify-otp")
    public ResponseEntity<LoginResponse> verifyForgotPasswordOtp(
            @Valid @RequestBody VerifyOtpRequest request) {

        LoginResponse response =
                authService.verifyForgotPasswordOtp(
                        request.getEmail(),
                        request.getOtp()
                );

        return ResponseEntity.ok(response);
    }
}