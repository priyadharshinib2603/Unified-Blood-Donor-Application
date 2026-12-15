package com.smartblood.backend.entity;

import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "password_reset_otps")
public class PasswordResetOtp {

    // ==========================================================
    // PRIMARY KEY
    // ==========================================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    // ==========================================================
    // USER EMAIL
    // ==========================================================

    @Column(
            nullable = false,
            length = 255
    )
    private String email;


    // ==========================================================
    // OTP HASH
    // ==========================================================
    //
    // The actual OTP is NOT stored directly.
    // BCrypt hash is stored instead.
    //
    // ==========================================================

    @Column(
            nullable = false,
            length = 255
    )
    private String otpHash;


    // ==========================================================
    // EXPIRY
    // ==========================================================

    @Column(nullable = false)
    private LocalDateTime expiresAt;


    // ==========================================================
    // USED STATUS
    // ==========================================================

    @Column(nullable = false)
    private Boolean used = false;


    // ==========================================================
    // CREATED AT
    // ==========================================================

    @Column(nullable = false)
    private LocalDateTime createdAt;


    // ==========================================================
    // VERIFIED AT
    // ==========================================================

    private LocalDateTime verifiedAt;


    // ==========================================================
    // PRE PERSIST
    // ==========================================================

    @PrePersist
    protected void onCreate() {

        if (createdAt == null) {
            createdAt = LocalDateTime.now();
        }

        if (used == null) {
            used = false;
        }
    }


    // ==========================================================
    // GETTERS / SETTERS
    // ==========================================================

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getOtpHash() {
        return otpHash;
    }

    public void setOtpHash(String otpHash) {
        this.otpHash = otpHash;
    }

    public LocalDateTime getExpiresAt() {
        return expiresAt;
    }

    public void setExpiresAt(LocalDateTime expiresAt) {
        this.expiresAt = expiresAt;
    }

    public Boolean getUsed() {
        return used;
    }

    public void setUsed(Boolean used) {
        this.used = used;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public LocalDateTime getVerifiedAt() {
        return verifiedAt;
    }

    public void setVerifiedAt(LocalDateTime verifiedAt) {
        this.verifiedAt = verifiedAt;
    }
}