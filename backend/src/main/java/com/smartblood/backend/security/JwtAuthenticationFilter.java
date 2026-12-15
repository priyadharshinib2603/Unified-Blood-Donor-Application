package com.smartblood.backend.security;

import com.smartblood.backend.service.CustomUserDetailsService;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;

@Component
public class JwtAuthenticationFilter
        extends OncePerRequestFilter {

    private final JwtService jwtService;
    private final CustomUserDetailsService userDetailsService;

    // ==========================================
    // Constructor
    // ==========================================

    public JwtAuthenticationFilter(
            JwtService jwtService,
            CustomUserDetailsService userDetailsService
    ) {

        this.jwtService = jwtService;
        this.userDetailsService = userDetailsService;
    }

    // ==========================================
    // JWT Filter
    // ==========================================

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain
    ) throws ServletException, IOException {

        // ==========================================
        // Request Information
        // ==========================================

        final String requestUri =
                request.getRequestURI();

        final String requestMethod =
                request.getMethod();

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "JWT FILTER"
        );

        System.out.println(
                "Request: "
                        + requestMethod
                        + " "
                        + requestUri
        );

        // ==========================================
        // Get Authorization Header
        // ==========================================

        final String authHeader =
                request.getHeader("Authorization");

        // ==========================================
        // No Authorization Header
        // ==========================================

        if (authHeader == null ||
                !authHeader.startsWith("Bearer ")) {

            System.out.println(
                    "Authorization Header: NOT FOUND"
            );

            System.out.println(
                    "=========================================="
            );

            filterChain.doFilter(
                    request,
                    response
            );

            return;
        }

        System.out.println(
                "Authorization Header: FOUND"
        );

        try {

            // ==========================================
            // Extract JWT Token
            // ==========================================

            String token =
                    authHeader.substring(7);

            // IMPORTANT:
            // Do not print the token itself.

            // ==========================================
            // Extract Username
            // ==========================================

            String username =
                    jwtService.extractUsername(token);

            System.out.println(
                    "Username: " + username
            );

            // ==========================================
            // Check Existing Authentication
            // ==========================================

            if (username != null &&
                    SecurityContextHolder
                            .getContext()
                            .getAuthentication() == null) {

                // ==========================================
                // Load User Details
                // ==========================================

                UserDetails userDetails =
                        userDetailsService
                                .loadUserByUsername(
                                        username
                                );

                System.out.println(
                        "User Loaded: "
                                + userDetails.getUsername()
                );

                // ==========================================
                // IMPORTANT DEBUG
                // ==========================================

                System.out.println(
                        "Authorities: "
                                + userDetails.getAuthorities()
                );

                System.out.println(
                        "Enabled: "
                                + userDetails.isEnabled()
                );

                // ==========================================
                // Validate Token
                // ==========================================

                boolean tokenValid =
                        jwtService.isTokenValid(
                                token,
                                userDetails.getUsername()
                        );

                System.out.println(
                        "Token Valid: "
                                + tokenValid
                );

                // ==========================================
                // Create Authentication
                // ==========================================

                if (tokenValid) {

                    UsernamePasswordAuthenticationToken
                            authToken =
                            new UsernamePasswordAuthenticationToken(
                                    userDetails,
                                    null,
                                    userDetails.getAuthorities()
                            );

                    authToken.setDetails(
                            new WebAuthenticationDetailsSource()
                                    .buildDetails(request)
                    );

                    SecurityContextHolder
                            .getContext()
                            .setAuthentication(
                                    authToken
                            );

                    System.out.println(
                            "Authentication: SUCCESS"
                    );

                    System.out.println(
                            "Authenticated User: "
                                    + SecurityContextHolder
                                    .getContext()
                                    .getAuthentication()
                                    .getName()
                    );

                    System.out.println(
                            "Granted Authorities: "
                                    + SecurityContextHolder
                                    .getContext()
                                    .getAuthentication()
                                    .getAuthorities()
                    );

                } else {

                    System.out.println(
                            "Authentication: FAILED - INVALID TOKEN"
                    );
                }

            } else {

                if (username == null) {

                    System.out.println(
                            "Username extraction failed."
                    );

                } else {

                    System.out.println(
                            "SecurityContext already contains authentication."
                    );
                }
            }

        } catch (Exception exception) {

            // ==========================================
            // JWT Error
            // ==========================================

            System.out.println(
                    "JWT Authentication Error: "
                            + exception.getClass()
                            .getSimpleName()
            );

            System.out.println(
                    "Error Message: "
                            + exception.getMessage()
            );

            // Do not expose token or password.

        }

        System.out.println(
                "=========================================="
        );

        // ==========================================
        // Continue Filter Chain
        // ==========================================

        filterChain.doFilter(
                request,
                response
        );
    }
}