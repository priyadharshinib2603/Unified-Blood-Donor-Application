package com.smartblood.backend.dto.common;

import com.smartblood.backend.enums.donor.BloodGroup;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class DonorDistanceDTO {

    // ==========================================
    // Donor Information
    // ==========================================

    private Long id;

    private String fullName;

    private BloodGroup bloodGroup;

    private String city;

    // ==========================================
    // Location Information
    // ==========================================

    private Double latitude;

    private Double longitude;

    // ==========================================
    // Distance From Hospital
    // ==========================================

    private Double distance;

    // ==========================================
    // Donor Availability
    // ==========================================

    private Boolean eligible;

    private Boolean available;

    private Boolean active;
}