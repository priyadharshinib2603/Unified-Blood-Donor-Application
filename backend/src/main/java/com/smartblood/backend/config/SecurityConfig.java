package com.smartblood.backend.config;

import com.smartblood.backend.security.JwtAuthenticationFilter;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import org.springframework.http.HttpMethod;

import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;


@Configuration
public class SecurityConfig {

    private final JwtAuthenticationFilter jwtAuthenticationFilter;

    private final AuthenticationProvider authenticationProvider;


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public SecurityConfig(
            JwtAuthenticationFilter jwtAuthenticationFilter,
            AuthenticationProvider authenticationProvider
    ) {

        this.jwtAuthenticationFilter =
                jwtAuthenticationFilter;

        this.authenticationProvider =
                authenticationProvider;
    }


    // ==========================================================
    // SECURITY FILTER CHAIN
    // ==========================================================

    @Bean
    public SecurityFilterChain securityFilterChain(
            HttpSecurity http
    ) throws Exception {

        System.out.println(
                "========== SECURITY CONFIG LOADED =========="
        );


        http

                // ==================================================
                // CSRF
                // ==================================================

                .csrf(csrf -> csrf.disable())


                // ==================================================
                // CORS
                // ==================================================

                .cors(Customizer.withDefaults())


                // ==================================================
                // SESSION
                // ==================================================

                .sessionManagement(session ->
                        session.sessionCreationPolicy(
                                SessionCreationPolicy.STATELESS
                        )
                )


                // ==================================================
                // AUTHORIZATION
                // ==================================================

                .authorizeHttpRequests(auth -> auth


                        // ==================================================
                        // PUBLIC ENDPOINTS
                        // ==================================================

                        .requestMatchers(

                                "/api/auth/login",

                                "/api/donors/register",

                                "/api/hospitals/register",
                                "/api/hospital/auth/register",
                                "/api/hospital/auth/login",

                                "/api/blood-banks/register",

                                "/api/admin/login",

                                "/api/email-test",

                                "/swagger-ui/**",
                                "/swagger-ui.html",
                                "/v3/api-docs/**",

                                "/error"

                        ).permitAll()


                        // ==================================================
                        // BLOOD BANK REGISTRATION
                        // ==================================================

                        .requestMatchers(
                                HttpMethod.POST,
                                "/api/blood-banks"
                        ).permitAll()


                        // ==================================================
                        // CORS PREFLIGHT
                        // ==================================================

                        .requestMatchers(
                                HttpMethod.OPTIONS,
                                "/**"
                        ).permitAll()


                        // ==================================================
                        // HOSPITAL MAP / DONOR SEARCH
                        // ==================================================

                        .requestMatchers(
                                HttpMethod.GET,
                                "/donors",
                                "/donors/nearest",
                                "/donors/radius",
                                "/donors/emergency"
                        )
                        .hasAnyRole(
                                "HOSPITAL",
                                "ADMIN"
                        )


                        // ==================================================
                        // DONOR APIs
                        // ==================================================

                        .requestMatchers(
                                "/api/donors/**"
                        )
                        .hasAnyRole(
                                "DONOR",
                                "ADMIN"
                        )


                        // ==================================================
                        // DONOR EMERGENCY RESPONSE APIs
                        // ==================================================

                        .requestMatchers(
                                "/donor-emergency-responses/**"
                        )
                        .hasAnyRole(
                                "DONOR",
                                "ADMIN"
                        )

// ==================================================
// HOSPITAL APIs
// ==================================================

// Public hospital information needed by
// the donor map.
                                .requestMatchers(
                                        HttpMethod.GET,
                                        "/api/hospitals"
                                )
                                .hasAnyRole(
                                        "DONOR",
                                        "HOSPITAL",
                                        "ADMIN"
                                )

// All other hospital APIs remain protected.
                                .requestMatchers(
                                        "/api/hospitals/**"
                                )
                                .hasAnyRole(
                                        "HOSPITAL",
                                        "ADMIN"
                                )


                        // ==================================================
                        // BLOOD BANK APIs
                        // ==================================================

                        .requestMatchers(
                                "/api/blood-banks/**"
                        )
                        .hasAnyRole(
                                "BLOOD_BANK",
                                "ADMIN"
                        )


                        // ==================================================
                        // INVENTORY
                        // ==================================================

                        .requestMatchers(
                                "/api/inventory/**"
                        )
                        .authenticated()


                        // ==================================================
                        // BLOOD REQUEST
                        // ==================================================

                        .requestMatchers(
                                "/api/requests/**"
                        )
                        .authenticated()


                        // ==================================================
                        // NOTIFICATIONS
                        // ==================================================

                        .requestMatchers(
                                "/api/notifications/**"
                        )
                        .authenticated()


                        // ==========================================
                        // DONOR EMERGENCY RESPONSE APIs
                        // ==========================================

                        .requestMatchers(
                                HttpMethod.POST,
                                "/donor-emergency-responses"
                        )
                        .hasAnyRole(
                                "DONOR",
                                "ADMIN"
                        )

                        .requestMatchers(
                                HttpMethod.GET,
                                "/donor-emergency-responses/**"
                        )
                        .hasAnyRole(
                                "DONOR",
                                "ADMIN"
                        )

                        .requestMatchers(
                                HttpMethod.PUT,
                                "/donor-emergency-responses/**"
                        )
                        .hasAnyRole(
                                "DONOR",
                                "ADMIN"
                        )
                        .requestMatchers(
                                "/api/auth/login",
                                "/api/auth/forgot-password",
                                "/api/auth/forgot-password/verify-otp"
                        ).permitAll()
                        .requestMatchers(
                                HttpMethod.DELETE,
                                "/donor-emergency-responses/**"
                        )
                        .hasAnyRole(
                                "DONOR",
                                "ADMIN"
                        )


                        // ==================================================
                        // DASHBOARD
                        // ==================================================

                        .requestMatchers(
                                "/api/dashboard/**"
                        )
                        .authenticated()


                        // ==================================================
                        // EVERYTHING ELSE
                        // ==================================================

                        .anyRequest()
                        .authenticated()
                )


                // ==================================================
                // AUTHENTICATION PROVIDER
                // ==================================================

                .authenticationProvider(
                        authenticationProvider
                )


                // ==================================================
                // JWT FILTER
                // ==================================================

                .addFilterBefore(
                        jwtAuthenticationFilter,
                        UsernamePasswordAuthenticationFilter.class
                );


        return http.build();
    }
}