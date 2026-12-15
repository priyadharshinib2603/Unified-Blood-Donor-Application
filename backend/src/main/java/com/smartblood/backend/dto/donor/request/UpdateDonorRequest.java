package com.smartblood.backend.dto.donor.request;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import lombok.Data;

@Data
public class UpdateDonorRequest {

    @NotBlank
    private String fullName;

    @Pattern(regexp = "^[0-9]{10}$")
    private String phoneNumber;

    @NotBlank
    private String city;

    @NotBlank
    private String district;

    @NotBlank
    private String state;

    @NotBlank
    @Pattern(regexp = "^[0-9]{6}$")
    private String pincode;

    @DecimalMin("50.0")
    private Double weight;

    @DecimalMin("0.1")
    private Double hemoglobinLevel;

    private Boolean available;

    private Double latitude;

    private Double longitude;
}