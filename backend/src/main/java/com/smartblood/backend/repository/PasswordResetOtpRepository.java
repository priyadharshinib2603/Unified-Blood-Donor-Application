package com.smartblood.backend.repository;

import com.smartblood.backend.entity.PasswordResetOtp;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface PasswordResetOtpRepository
        extends JpaRepository<PasswordResetOtp, Long> {

    // ==========================================================
    // GET LATEST OTP FOR EMAIL
    // ==========================================================

    Optional<PasswordResetOtp>
    findTopByEmailOrderByCreatedAtDesc(
            String email
    );
}