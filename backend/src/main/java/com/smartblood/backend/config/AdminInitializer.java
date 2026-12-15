package com.smartblood.backend.config;

import com.smartblood.backend.entity.User;
import com.smartblood.backend.enums.common.UserRole;
import com.smartblood.backend.repository.UserRepository;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
public class AdminInitializer {

    @Bean
    CommandLineRunner createAdmin(
            UserRepository userRepository,
            PasswordEncoder passwordEncoder
    ) {

        return args -> {

            String adminEmail =
                    "unifiedblooddonorappadmin@gmail.com";

            String adminPassword =
                    "Admin@123";

            if (userRepository.findByEmail(adminEmail).isEmpty()) {

                User admin = new User();

                admin.setEmail(adminEmail);

                admin.setPassword(
                        passwordEncoder.encode(adminPassword)
                );

                admin.setRole(UserRole.ADMIN);

                admin.setEnabled(true);

                userRepository.save(admin);

                System.out.println(
                        "=========================================="
                );

                System.out.println(
                        "ADMIN ACCOUNT CREATED"
                );

                System.out.println(
                        "Email: "
                                + adminEmail
                );

                System.out.println(
                        "Role: ADMIN"
                );

                System.out.println(
                        "=========================================="
                );

            } else {

                System.out.println(
                        "=========================================="
                );

                System.out.println(
                        "ADMIN ACCOUNT ALREADY EXISTS"
                );

                System.out.println(
                        "Email: "
                                + adminEmail
                );

                System.out.println(
                        "=========================================="
                );
            }
        };
    }
}