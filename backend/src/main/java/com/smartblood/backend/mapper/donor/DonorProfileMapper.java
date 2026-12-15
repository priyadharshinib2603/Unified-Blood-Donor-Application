package com.smartblood.backend.mapper.donor;

import com.smartblood.backend.dto.donor.response.DonorProfileResponse;
import com.smartblood.backend.entity.donor.Donor;
import org.springframework.stereotype.Component;
import com.smartblood.backend.dto.donor.request.UpdateDonorRequest;
@Component
public class DonorProfileMapper {

    public DonorProfileResponse toProfileResponse(Donor donor) {

        return DonorProfileResponse.builder()

                .id(donor.getId())
                .fullName(donor.getFullName())
                .email(donor.getEmail())
                .phoneNumber(donor.getPhoneNumber())

                .bloodGroup(donor.getBloodGroup())

                .age(donor.getAge())
                .gender(donor.getGender())

                .city(donor.getCity())
                .district(donor.getDistrict())
                .state(donor.getState())
                .pincode(donor.getPincode())

                .weight(donor.getWeight())
                .hemoglobinLevel(donor.getHemoglobinLevel())

                .eligible(donor.getEligible())
                .eligibilityReason(donor.getEligibilityReason())

                .available(donor.getAvailable())

                .totalDonations(donor.getTotalDonations())
                .successfulDonations(donor.getSuccessfulDonations())
                .lastDonationDate(donor.getLastDonationDate())

                .reliabilityScore(donor.getReliabilityScore())

                .responseRate(donor.getResponseRate())
                .build();
    }
    public void updateDonorFromRequest(
            Donor donor,
            UpdateDonorRequest request) {

        donor.setFullName(request.getFullName());
        donor.setPhoneNumber(request.getPhoneNumber());

        donor.setWeight(request.getWeight());
        donor.setHemoglobinLevel(request.getHemoglobinLevel());

        donor.setCity(request.getCity());
        donor.setDistrict(request.getDistrict());
        donor.setState(request.getState());
        donor.setPincode(request.getPincode());

        // Removed:
        // donor.setAvailable(request.getAvailable());
    }
}