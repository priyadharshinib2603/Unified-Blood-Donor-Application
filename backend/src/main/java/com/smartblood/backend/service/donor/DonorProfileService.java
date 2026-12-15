package com.smartblood.backend.service.donor;
import com.smartblood.backend.dto.donor.request.AvailabilityUpdateRequest;
import com.smartblood.backend.dto.donor.request.UpdateDonorRequest;
import com.smartblood.backend.dto.donor.response.DonorProfileResponse;
import com.smartblood.backend.entity.User;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.exception.ResourceNotFoundException;
import com.smartblood.backend.repository.UserRepository;
import com.smartblood.backend.repository.donor.DonorRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import com.smartblood.backend.mapper.donor.DonorProfileMapper;
@Service
@RequiredArgsConstructor
public class DonorProfileService {

    private final DonorRepository donorRepository;

    private final UserRepository userRepository;
// =========================
// Get Logged-in Donor
// =========================
private final DonorProfileMapper donorProfileMapper;
    private Donor getLoggedInDonor() {

        Authentication authentication =
                SecurityContextHolder.getContext().getAuthentication();

        String email = authentication.getName();

        User user = userRepository.findByEmail(email)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Logged-in user not found."
                        ));

        return donorRepository.findByUser(user)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Donor profile not found."
                        ));
    }
    public DonorProfileResponse getLoggedInDonorProfile() {

        Donor donor = getLoggedInDonor();

        return donorProfileMapper.toProfileResponse(donor);
    }
// =========================
// Update Donor Profile
// =========================

    public DonorProfileResponse updateLoggedInDonorProfile(
            UpdateDonorRequest request) {

        // Get the logged-in donor
        Donor donor = getLoggedInDonor();

        // Update editable fields
        donorProfileMapper.updateDonorFromRequest(donor, request);

        // Save updated donor
        Donor updatedDonor = donorRepository.save(donor);

        // Return updated profile
        return donorProfileMapper.toProfileResponse(updatedDonor);
    }
    // =========================
// Update Donor Availability
// =========================

    public DonorProfileResponse updateAvailability(
            AvailabilityUpdateRequest request) {

        // Get logged-in donor
        Donor donor = getLoggedInDonor();

        // Update availability only
        donor.setAvailable(request.getAvailable());

        // Save
        Donor updatedDonor = donorRepository.save(donor);

        // Return updated profile
        return donorProfileMapper.toProfileResponse(updatedDonor);
    }
}