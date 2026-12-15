package com.smartblood.backend.entity;

import com.smartblood.backend.enums.common.UserRole;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.PrePersist;
import jakarta.persistence.PreUpdate;
import jakarta.persistence.Table;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class User {

    // ==========================================
    // PRIMARY KEY
    // ==========================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    // ==========================================
    // EMAIL
    // ==========================================
    //
    // Used as the username during authentication.
    //
    // Example:
    // priyadharshini@gmail.com
    //
    // ==========================================

    @Column(
            nullable = false,
            unique = true
    )
    private String email;


    // ==========================================
    // PASSWORD
    // ==========================================
    //
    // IMPORTANT:
    // This field must contain the BCrypt
    // encrypted password.
    //
    // Never store a plain-text password here.
    //
    // ==========================================

    @Column(nullable = false)
    private String password;


    // ==========================================
    // USER ROLE
    // ==========================================
    //
    // Possible roles depend on UserRole enum.
    //
    // Examples:
    //
    // DONOR
    // HOSPITAL
    // BLOOD_BANK
    // ADMIN
    //
    // ==========================================

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private UserRole role;


    // ==========================================
    // ACCOUNT STATUS
    // ==========================================
    //
    // true  → account can log in
    // false → account is disabled
    //
    // ==========================================

    @Column(nullable = false)
    private Boolean enabled = true;

// ==========================================
// PASSWORD RESET OTP
// ==========================================
//
// Stores the BCrypt encoded OTP.
// Never store the actual OTP in database.
//

    @Column
    private String passwordResetOtp;


// ==========================================
// PASSWORD RESET OTP EXPIRY
// ==========================================

    @Column
    private LocalDateTime passwordResetOtpExpiresAt;
    // ==========================================
    // AUDIT - CREATED AT
    // ==========================================

    @Column(
            nullable = false,
            updatable = false
    )
    private LocalDateTime createdAt;


    // ==========================================
    // AUDIT - UPDATED AT
    // ==========================================

    @Column(nullable = false)
    private LocalDateTime updatedAt;


    // ==========================================
    // CREATE
    // ==========================================

    @PrePersist
    protected void onCreate() {

        LocalDateTime now =
                LocalDateTime.now();

        createdAt = now;
        updatedAt = now;

        // --------------------------------------
        // Default account status
        // --------------------------------------

        if (enabled == null) {
            enabled = true;
        }
    }


    // ==========================================
    // UPDATE
    // ==========================================

    @PreUpdate
    protected void onUpdate() {

        updatedAt =
                LocalDateTime.now();

        // --------------------------------------
        // Safety fallback
        // --------------------------------------

        if (enabled == null) {
            enabled = true;
        }
    }
}