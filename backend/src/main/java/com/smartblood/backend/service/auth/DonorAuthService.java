package com.smartblood.backend.service.auth;

import com.smartblood.backend.dto.donor.request.DonorRegisterRequest;
import com.smartblood.backend.dto.donor.response.DonorRegisterResponse;
import com.smartblood.backend.entity.User;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.enums.common.UserRole;
import com.smartblood.backend.exception.DuplicateResourceException;
import com.smartblood.backend.repository.UserRepository;
import com.smartblood.backend.repository.donor.DonorRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;

@Service
@RequiredArgsConstructor
public class DonorAuthService {

    private final UserRepository userRepository;
    private final DonorRepository donorRepository;
    private final PasswordEncoder passwordEncoder;

    @Transactional
    public DonorRegisterResponse registerDonor(DonorRegisterRequest request) {

        try {

            // Check duplicate email
            if (userRepository.existsByEmail(request.getEmail())) {
                throw new DuplicateResourceException("Email is already registered.");
            }

            // Check duplicate phone
            if (donorRepository.existsByPhoneNumber(request.getPhoneNumber())) {
                throw new DuplicateResourceException("Phone number is already registered.");
            }

            // Password validation
            if (!request.getPassword().equals(request.getConfirmPassword())) {
                throw new IllegalArgumentException("Passwords do not match.");
            }

            // Calculate age
            int age = LocalDate.now().getYear() - request.getDateOfBirth().getYear();

            if (LocalDate.now().getDayOfYear() < request.getDateOfBirth().getDayOfYear()) {
                age--;
            }

            if (age < 18 || age > 65) {
                throw new IllegalArgumentException(
                        "Donor age must be between 18 and 65 years."
                );
            }

            // Save User
            User user = new User();

            user.setEmail(request.getEmail());
            user.setPassword(passwordEncoder.encode(request.getPassword()));
            user.setRole(UserRole.DONOR);
            user.setEnabled(true);

            user = userRepository.save(user);

            // Save Donor
            Donor donor = new Donor();

            donor.setUser(user);

            donor.setFullName(request.getFullName());
            donor.setEmail(request.getEmail());
            donor.setPhoneNumber(request.getPhoneNumber());

            donor.setGender(request.getGender());
            donor.setBloodGroup(request.getBloodGroup());

            donor.setDateOfBirth(request.getDateOfBirth());
            donor.setAge(age);

            donor.setWeight(request.getWeight());
            donor.setLastDonationDate(request.getLastDonationDate());

            donor.setState(request.getState());
            donor.setDistrict(request.getDistrict());
            donor.setCity(request.getCity());
            donor.setPincode(request.getPincode());

            donor.setLatitude(request.getLatitude());
            donor.setLongitude(request.getLongitude());

            donor.setAvailable(request.getAvailable());

            try {

                donor = donorRepository.save(donor);

            } catch (Exception e) {

                e.printStackTrace();

                throw e;
            }

            return new DonorRegisterResponse(
                    donor.getId(),
                    donor.getFullName(),
                    donor.getEmail(),
                    "Donor registered successfully."
            );

        } catch (Exception e) {

            e.printStackTrace();

            throw e;
        }
    }
}