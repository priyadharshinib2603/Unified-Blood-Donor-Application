package com.smartblood.backend.dto.admin.response;

import com.smartblood.backend.enums.donor.BloodGroup;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AdminDonorResponse {

    // ==========================================
    // DONOR IDENTIFICATION
    // ==========================================

    private Long id;

    private Long userId;


    // ==========================================
    // ACCOUNT INFORMATION
    // ==========================================

    private String email;

    private Boolean enabled;


    // ==========================================
    // PERSONAL INFORMATION
    // ==========================================

    private String fullName;

    private Integer age;

    private String gender;

    private BloodGroup bloodGroup;

    private String phoneNumber;


    // ==========================================
    // LOCATION INFORMATION
    // ==========================================

    private String city;

    private String district;

    private String state;

    private String pincode;

    private Double latitude;

    private Double longitude;


    // ==========================================
    // MEDICAL INFORMATION
    // ==========================================

    private Double weight;

    private Double hemoglobinLevel;

    private LocalDate lastDonationDate;

    private Boolean pregnant;

    private Boolean breastfeeding;

    private Boolean recentTattoo;

    private Boolean recentIllness;

    private Boolean recentTravel;

    private Boolean hivPositive;

    private Boolean drugUsage;


    // ==========================================
    // DONOR STATUS
    // ==========================================

    private Boolean eligible;

    private String eligibilityReason;

    private Boolean available;

    private Boolean active;


    // ==========================================
    // AI INFORMATION
    // ==========================================

    private Double reliabilityScore;

    private Double responseRate;

    private Double averageResponseTime;

    private Integer successfulDonations;

    private Integer totalDonations;

    private Integer totalRequestsAccepted;

    private Integer totalRequestsRejected;

    private Integer cancelledRequests;

    private Integer emergencyResponses;

    private Integer totalLogins;

    private Boolean aiEnabled;

    private LocalDateTime lastActive;


    // ==========================================
    // AUDIT INFORMATION
    // ==========================================

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}