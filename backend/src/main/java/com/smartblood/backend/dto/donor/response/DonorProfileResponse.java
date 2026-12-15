package com.smartblood.backend.dto.donor.response;
import java.time.LocalDate;
import com.smartblood.backend.enums.donor.BloodGroup;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DonorProfileResponse {

    private Long id;
    private String fullName;
    private String email;
    private String phoneNumber;

    private BloodGroup bloodGroup;

    private Integer age;
    private String gender;

    private String city;
    private String district;
    private String state;
    private String pincode;

    private Double weight;
    private Double hemoglobinLevel;

    private Boolean eligible;
    private String eligibilityReason;

    private Boolean available;

    private Integer totalDonations;
    private Integer successfulDonations;
    private LocalDate lastDonationDate;

    private Double reliabilityScore;

    private Double responseRate;
}