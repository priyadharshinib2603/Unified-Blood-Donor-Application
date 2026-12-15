package com.smartblood.backend.service;

import com.smartblood.backend.entity.User;
import com.smartblood.backend.repository.UserRepository;

import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;

import org.springframework.stereotype.Service;

@Service
public class CustomUserDetailsService
        implements UserDetailsService {

    private final UserRepository userRepository;

    // ==========================================
    // Constructor
    // ==========================================

    public CustomUserDetailsService(
            UserRepository userRepository
    ) {
        this.userRepository = userRepository;
    }

    // ==========================================
    // Load User By Username
    // ==========================================

    @Override
    public UserDetails loadUserByUsername(
            String username
    ) throws UsernameNotFoundException {

        User user =
                userRepository.findByEmail(username)
                        .orElseThrow(() ->
                                new UsernameNotFoundException(
                                        "User not found"
                                )
                        );

        // ==========================================
        // Spring Security User
        // ==========================================

        return org.springframework.security
                .core.userdetails.User
                .withUsername(user.getEmail())
                .password(user.getPassword())

                // Converts:
                //
                // HOSPITAL
                //      ↓
                // ROLE_HOSPITAL
                //
                .roles(user.getRole().name())

                .disabled(!user.getEnabled())

                .build();
    }
}