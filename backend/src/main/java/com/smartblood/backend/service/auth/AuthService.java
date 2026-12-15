package com.smartblood.backend.service.auth;

import com.smartblood.backend.dto.auth.ForgotPasswordRequest;
import com.smartblood.backend.dto.auth.ForgotPasswordResponse;
import com.smartblood.backend.dto.auth.LoginRequest;
import com.smartblood.backend.dto.auth.LoginResponse;
import com.smartblood.backend.dto.auth.VerifyOtpRequest;
import com.smartblood.backend.entity.PasswordResetOtp;
import com.smartblood.backend.entity.User;
import com.smartblood.backend.exception.BadRequestException;
import com.smartblood.backend.exception.UnauthorizedException;
import com.smartblood.backend.repository.PasswordResetOtpRepository;
import com.smartblood.backend.repository.UserRepository;
import com.smartblood.backend.security.JwtService;
import com.smartblood.backend.service.email.EmailService;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.SecureRandom;
import java.time.LocalDateTime;

@Service
public class AuthService {

    // ==========================================================
    // DEPENDENCIES
    // ==========================================================

    private final UserRepository userRepository;

    private final JwtService jwtService;

    private final PasswordEncoder passwordEncoder;

    private final PasswordResetOtpRepository passwordResetOtpRepository;

    private final EmailService emailService;


    // ==========================================================
    // OTP CONFIGURATION
    // ==========================================================

    private static final int OTP_EXPIRATION_MINUTES = 5;

    private static final int OTP_LENGTH = 6;


    // ==========================================================
    // SECURE RANDOM
    // ==========================================================

    private final SecureRandom secureRandom = new SecureRandom();


    // ==========================================================
    // CONSTRUCTOR
    // ==========================================================

    public AuthService(
            UserRepository userRepository,
            JwtService jwtService,
            PasswordEncoder passwordEncoder,
            PasswordResetOtpRepository passwordResetOtpRepository,
            EmailService emailService) {

        this.userRepository = userRepository;

        this.jwtService = jwtService;

        this.passwordEncoder = passwordEncoder;

        this.passwordResetOtpRepository =
                passwordResetOtpRepository;

        this.emailService = emailService;

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "AUTH SERVICE INITIALIZED"
        );

        System.out.println(
                "PasswordResetOtpRepository: "
                        + passwordResetOtpRepository
        );

        System.out.println(
                "PasswordEncoder: "
                        + passwordEncoder.getClass().getSimpleName()
        );

        System.out.println(
                "=========================================="
        );
    }


    // ==========================================================
    // LOGIN
    // ==========================================================

    public LoginResponse login(
            LoginRequest request) {

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "              NORMAL LOGIN"
        );

        System.out.println(
                "=========================================="
        );

        String email = request.getEmail()
                .trim()
                .toLowerCase();

        System.out.println(
                "Login Email: " + email
        );

        // ==========================================
        // FIND USER
        // ==========================================

        User user = userRepository
                .findByEmail(email)
                .orElseThrow(() ->
                        new UnauthorizedException(
                                "Invalid email or password"
                        )
                );

        System.out.println(
                "User Found: YES"
        );

        System.out.println(
                "User Role: "
                        + user.getRole()
        );

        System.out.println(
                "User Enabled: "
                        + user.getEnabled()
        );


        // ==========================================
        // VERIFY PASSWORD
        // ==========================================

        boolean passwordMatches =
                passwordEncoder.matches(
                        request.getPassword(),
                        user.getPassword()
                );

        System.out.println(
                "Password Matches: "
                        + passwordMatches
        );

        if (!passwordMatches) {

            System.out.println(
                    "LOGIN FAILED: INVALID PASSWORD"
            );

            throw new UnauthorizedException(
                    "Invalid email or password"
            );
        }


        // ==========================================
        // CHECK ACCOUNT STATUS
        // ==========================================

        if (!Boolean.TRUE.equals(
                user.getEnabled())) {

            System.out.println(
                    "LOGIN FAILED: ACCOUNT DISABLED"
            );

            throw new UnauthorizedException(
                    "Account is disabled"
            );
        }


        // ==========================================
        // GENERATE JWT
        // ==========================================

        String token =
                jwtService.generateToken(
                        user.getEmail(),
                        user.getRole().name()
                );

        System.out.println(
                "JWT GENERATED: YES"
        );

        System.out.println(
                "LOGIN SUCCESSFUL"
        );

        System.out.println(
                "=========================================="
        );


        return new LoginResponse(
                token,
                user.getEmail(),
                user.getRole(),
                "Login successful."
        );
    }


    // ==========================================================
    // FORGOT PASSWORD - SEND OTP
    // ==========================================================

    @Transactional
    public ForgotPasswordResponse
    sendForgotPasswordOtp(
            String email) {

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "      FORGOT PASSWORD - SEND OTP"
        );

        System.out.println(
                "=========================================="
        );

        System.out.println(
                "Original Email: ["
                        + email
                        + "]"
        );


        // ======================================================
        // VALIDATE EMAIL
        // ======================================================

        if (email == null ||
                email.trim().isEmpty()) {

            System.out.println(
                    "ERROR: EMAIL IS NULL OR EMPTY"
            );

            throw new BadRequestException(
                    "Email is required."
            );
        }

        email =
                email.trim().toLowerCase();

        System.out.println(
                "Normalized Email: ["
                        + email
                        + "]"
        );


        // ======================================================
        // FIND USER
        // ======================================================

        System.out.println(
                "Searching user by email..."
        );

        User user =
                userRepository
                        .findByEmail(email)
                        .orElseThrow(() -> {

                            System.out.println(
                                    "ERROR: USER NOT FOUND"
                            );

                            return new BadRequestException(
                                    "No account is registered with this email address."
                            );
                        });

        System.out.println(
                "USER FOUND: YES"
        );

        System.out.println(
                "User Email: "
                        + user.getEmail()
        );

        System.out.println(
                "User Role: "
                        + user.getRole()
        );

        System.out.println(
                "User Enabled: "
                        + user.getEnabled()
        );


        // ======================================================
        // CHECK ACCOUNT STATUS
        // ======================================================

        if (!Boolean.TRUE.equals(
                user.getEnabled())) {

            System.out.println(
                    "ERROR: ACCOUNT DISABLED"
            );

            throw new BadRequestException(
                    "This account is disabled."
            );
        }

        System.out.println(
                "Account Status: ENABLED"
        );


        // ======================================================
        // FIND PREVIOUS OTP
        // ======================================================

        System.out.println(
                "Checking previous OTP records..."
        );

        passwordResetOtpRepository
                .findTopByEmailOrderByCreatedAtDesc(
                        email
                )
                .ifPresentOrElse(
                        previousOtp -> {

                            System.out.println(
                                    "Previous OTP record FOUND"
                            );

                            System.out.println(
                                    "Previous OTP ID: "
                                            + previousOtp.getId()
                            );

                            System.out.println(
                                    "Previous OTP Created At: "
                                            + previousOtp.getCreatedAt()
                            );

                            System.out.println(
                                    "Previous OTP Expires At: "
                                            + previousOtp.getExpiresAt()
                            );

                            System.out.println(
                                    "Previous OTP Used: "
                                            + previousOtp.getUsed()
                            );

                            previousOtp.setUsed(true);

                            passwordResetOtpRepository.save(
                                    previousOtp
                            );

                            System.out.println(
                                    "Previous OTP marked as USED"
                            );
                        },
                        () -> {

                            System.out.println(
                                    "No previous OTP record found"
                            );
                        }
                );


        // ======================================================
        // GENERATE OTP
        // ======================================================

        String otp =
                generateOtp();

        System.out.println(
                "------------------------------------------"
        );

        System.out.println(
                "NEW OTP GENERATED"
        );

        // DEBUG ONLY:
        // We are printing the OTP temporarily so we can compare
        // it with the OTP received in the email.
        //
        // Remove this line after debugging.

        System.out.println(
                "DEBUG OTP: "
                        + otp
        );

        System.out.println(
                "OTP Length: "
                        + otp.length()
        );

        System.out.println(
                "------------------------------------------"
        );


        // ======================================================
        // HASH OTP
        // ======================================================

        String otpHash =
                passwordEncoder.encode(otp);
        System.out.println("==========================================");
        System.out.println("OTP DEBUG - GENERATION");
        System.out.println("==========================================");
        System.out.println("Generated OTP: " + otp);
        System.out.println("OTP Length: " + otp.length());
        System.out.println("Hash Created: " + (otpHash != null));
        System.out.println("Hash Length: " +
                (otpHash != null ? otpHash.length() : 0));

        boolean selfTest =
                passwordEncoder.matches(otp, otpHash);

        System.out.println("BCrypt Self-Test: " + selfTest);

        if (!selfTest) {
            System.out.println("!!!!!!!!!!!! OTP HASH GENERATION FAILED !!!!!!!!!!!!");
        }

        System.out.println("==========================================");
        System.out.println(
                "OTP HASH GENERATED: YES"
        );

        System.out.println(
                "OTP HASH LENGTH: "
                        + otpHash.length()
        );

        // DO NOT PRINT THE ACTUAL HASH.


        // ======================================================
        // CREATE OTP RECORD
        // ======================================================

        PasswordResetOtp otpRecord =
                new PasswordResetOtp();

        otpRecord.setEmail(email);

        otpRecord.setOtpHash(otpHash);

        LocalDateTime expiry =
                LocalDateTime.now()
                        .plusMinutes(
                                OTP_EXPIRATION_MINUTES
                        );

        otpRecord.setExpiresAt(expiry);

        otpRecord.setUsed(false);


        System.out.println(
                "OTP RECORD CREATED"
        );

        System.out.println(
                "OTP Email: "
                        + otpRecord.getEmail()
        );

        System.out.println(
                "OTP Expires At: "
                        + otpRecord.getExpiresAt()
        );

        System.out.println(
                "OTP Used: "
                        + otpRecord.getUsed()
        );


        // ======================================================
        // SAVE OTP
        // ======================================================

        PasswordResetOtp savedOtp =
                passwordResetOtpRepository.save(
                        otpRecord
                );

        System.out.println(
                "OTP RECORD SAVED"
        );

        System.out.println(
                "Saved OTP ID: "
                        + savedOtp.getId()
        );

        System.out.println(
                "Saved OTP Email: "
                        + savedOtp.getEmail()
        );

        System.out.println(
                "Saved OTP Created At: "
                        + savedOtp.getCreatedAt()
        );

        System.out.println(
                "Saved OTP Expires At: "
                        + savedOtp.getExpiresAt()
        );

        System.out.println(
                "Saved OTP Used: "
                        + savedOtp.getUsed()
        );


        // ======================================================
        // SEND EMAIL
        // ======================================================

        String subject =
                "Smart Blood Donor - OTP Verification";

        String message =
                "Hello "
                        + user.getEmail()
                        + ",\n\n"

                        + "Your OTP for account verification is:\n\n"

                        + otp
                        + "\n\n"

                        + "This OTP is valid for "
                        + OTP_EXPIRATION_MINUTES
                        + " minutes.\n\n"

                        + "Please enter this OTP in the Smart Blood "
                        + "Donor application to continue.\n\n"

                        + "If you did not request this OTP, "
                        + "please ignore this email.\n\n"

                        + "Regards,\n"
                        + "Smart Blood Donor Team";


        System.out.println(
                "Sending OTP email..."
        );

        emailService.sendEmail(
                email,
                subject,
                message
        );

        System.out.println(
                "OTP EMAIL SENT SUCCESSFULLY"
        );

        System.out.println(
                "=========================================="
        );


        return new ForgotPasswordResponse(
                "OTP has been sent to your registered email address."
        );
    }


    // ==========================================================
    // VERIFY FORGOT PASSWORD OTP
    // ==========================================================
// ==========================================================
// VERIFY FORGOT PASSWORD OTP - DEBUG VERSION
// ==========================================================

    @Transactional
    public LoginResponse verifyForgotPasswordOtp(
            String email,
            String otp) {

        System.out.println();
        System.out.println("==================================================");
        System.out.println("        VERIFY FORGOT PASSWORD OTP");
        System.out.println("==================================================");

        // ======================================================
        // RECEIVED VALUES
        // ======================================================

        System.out.println("[1] Raw Email      : " + email);
        System.out.println("[2] Raw OTP Length : "
                + (otp == null ? "NULL" : otp.length()));

        // ======================================================
        // VALIDATE EMAIL
        // ======================================================

        if (email == null ||
                email.trim().isEmpty()) {

            System.out.println("[ERROR] Email is NULL or EMPTY");

            throw new BadRequestException(
                    "Email is required."
            );
        }

        final String normalizedEmail =
                email.trim().toLowerCase();

        System.out.println(
                "[3] Normalized Email: " + normalizedEmail
        );

        // ======================================================
        // VALIDATE OTP
        // ======================================================

        if (otp == null) {

            System.out.println("[ERROR] OTP is NULL");

            throw new BadRequestException(
                    "OTP is required."
            );
        }

        otp = otp.trim();

        System.out.println("[4] Normalized OTP Length: "
                + otp.length());

        if (!otp.matches("\\d{6}")) {

            System.out.println(
                    "[ERROR] OTP format invalid. Expected exactly 6 digits."
            );

            throw new BadRequestException(
                    "OTP must contain exactly 6 digits."
            );
        }

        System.out.println("[5] OTP Format: VALID");

        // ======================================================
        // FIND USER
        // ======================================================

        System.out.println("[6] Searching user by email...");

        User user =
                userRepository
                        .findByEmail(normalizedEmail)
                        .orElseThrow(() -> {

                            System.out.println(
                                    "[ERROR] USER NOT FOUND"
                            );

                            System.out.println(
                                    "[ERROR] Email searched: "
                                            + normalizedEmail
                            );

                            return new UnauthorizedException(
                                    "User account not found."
                            );
                        });

        System.out.println("[7] USER FOUND");
        System.out.println("[8] User Email: "
                + user.getEmail());
        System.out.println("[9] User Role : "
                + user.getRole());
        System.out.println("[10] User Enabled: "
                + user.getEnabled());

        // ======================================================
        // CHECK ACCOUNT STATUS
        // ======================================================

        if (!Boolean.TRUE.equals(
                user.getEnabled())) {

            System.out.println(
                    "[ERROR] USER ACCOUNT IS DISABLED"
            );

            throw new UnauthorizedException(
                    "Account is disabled."
            );
        }

        System.out.println("[11] Account Status: ENABLED");

        // ======================================================
        // GET LATEST OTP
        // ======================================================

        System.out.println();
        System.out.println(
                "[12] Searching PasswordResetOtp table..."
        );

        PasswordResetOtp otpRecord =
                passwordResetOtpRepository
                        .findTopByEmailOrderByCreatedAtDesc(
                                normalizedEmail
                        )
                        .orElseThrow(() -> {

                            System.out.println(
                                    "[ERROR] NO OTP RECORD FOUND"
                            );

                            System.out.println(
                                    "[ERROR] Email searched: "
                                            + email
                            );

                            return new UnauthorizedException(
                                    "OTP not found. Please request a new OTP."
                            );
                        });

        // ======================================================
        // OTP RECORD FOUND
        // ======================================================

        System.out.println(
                "[13] OTP RECORD FOUND"
        );

        System.out.println(
                "[14] OTP Record ID: "
                        + otpRecord.getId()
        );

        System.out.println(
                "[15] OTP Record Email: "
                        + otpRecord.getEmail()
        );

        System.out.println(
                "[16] OTP Used: "
                        + otpRecord.getUsed()
        );

        System.out.println(
                "[17] OTP Created At: "
                        + otpRecord.getCreatedAt()
        );

        System.out.println(
                "[18] OTP Expires At: "
                        + otpRecord.getExpiresAt()
        );

        System.out.println(
                "[19] Current Server Time: "
                        + LocalDateTime.now()
        );

        System.out.println(
                "[20] OTP Hash Exists: "
                        + (otpRecord.getOtpHash() != null)
        );

        // ======================================================
        // CHECK EMAIL MATCH
        // ======================================================

        boolean emailMatches =
                normalizedEmail.equalsIgnoreCase(
                        otpRecord.getEmail()
                );

        System.out.println(
                "[21] Email Match: "
                        + emailMatches
        );

        // ======================================================
        // CHECK USED
        // ======================================================

        if (Boolean.TRUE.equals(
                otpRecord.getUsed())) {

            System.out.println(
                    "[ERROR] OTP HAS ALREADY BEEN USED"
            );

            throw new UnauthorizedException(
                    "This OTP has already been used. Please request a new OTP."
            );
        }

        System.out.println(
                "[22] OTP Used Check: PASSED"
        );

        // ======================================================
        // CHECK EXPIRY
        // ======================================================

        LocalDateTime now =
                LocalDateTime.now();

        LocalDateTime expiry =
                otpRecord.getExpiresAt();

        System.out.println(
                "[23] Current Time: "
                        + now
        );

        System.out.println(
                "[24] Expiry Time: "
                        + expiry
        );

        if (expiry == null) {

            System.out.println(
                    "[ERROR] OTP EXPIRY IS NULL"
            );

            throw new UnauthorizedException(
                    "OTP expiry information is missing."
            );
        }

        if (expiry.isBefore(now)) {

            System.out.println(
                    "[ERROR] OTP HAS EXPIRED"
            );

            System.out.println(
                    "[ERROR] Expired At: "
                            + expiry
            );

            throw new UnauthorizedException(
                    "OTP has expired. Please request a new OTP."
            );
        }

        System.out.println(
                "[25] OTP Expiry Check: PASSED"
        );

        // ======================================================
        // VERIFY HASH
        // ======================================================

        System.out.println();
        System.out.println(
                "[26] Comparing entered OTP with stored hash..."
        );

        boolean otpMatches =
                passwordEncoder.matches(
                        otp,
                        otpRecord.getOtpHash()
                );

        System.out.println(
                "[27] PasswordEncoder.matches(): "
                        + otpMatches
        );

        // ======================================================
        // INVALID OTP
        // ======================================================

        if (!otpMatches) {

            System.out.println();
            System.out.println(
                    "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
            );

            System.out.println(
                    "[ERROR] OTP HASH DOES NOT MATCH"
            );

            System.out.println(
                    "[ERROR] Entered OTP Length: "
                            + otp.length()
            );

            System.out.println(
                    "[ERROR] Record ID: "
                            + otpRecord.getId()
            );

            System.out.println(
                    "[ERROR] Record Created At: "
                            + otpRecord.getCreatedAt()
            );

            System.out.println(
                    "[ERROR] Record Expires At: "
                            + otpRecord.getExpiresAt()
            );

            System.out.println(
                    "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
            );

            throw new UnauthorizedException(
                    "Invalid OTP."
            );
        }

        // ======================================================
        // OTP VALID
        // ======================================================

        System.out.println();
        System.out.println(
                "**********************************************"
        );

        System.out.println(
                "[28] OTP MATCH: SUCCESS"
        );

        System.out.println(
                "[29] OTP VERIFICATION: SUCCESS"
        );

        System.out.println(
                "**********************************************"
        );

        // ======================================================
        // MARK OTP AS USED
        // ======================================================

        otpRecord.setUsed(true);

        otpRecord.setVerifiedAt(
                LocalDateTime.now()
        );

        passwordResetOtpRepository.save(
                otpRecord
        );

        System.out.println(
                "[30] OTP marked as USED"
        );

        // ======================================================
        // GENERATE JWT
        // ======================================================

        System.out.println(
                "[31] Generating JWT..."
        );

        String token =
                jwtService.generateToken(
                        user.getEmail(),
                        user.getRole().name()
                );

        System.out.println(
                "[32] JWT Generated Successfully"
        );

        // ======================================================
        // RETURN LOGIN RESPONSE
        // ======================================================

        System.out.println();
        System.out.println(
                "=================================================="
        );

        System.out.println(
                "       OTP LOGIN SUCCESSFUL"
        );

        System.out.println(
                "Email: " + user.getEmail()
        );

        System.out.println(
                "Role : " + user.getRole()
        );

        System.out.println(
                "=================================================="
        );

        return new LoginResponse(
                token,
                user.getEmail(),
                user.getRole(),
                "OTP verified successfully. Login successful."
        );
    }


    // ==========================================================
    // GENERATE OTP
    // ==========================================================

    private String generateOtp() {

        int minimum = 100000;

        int maximum = 999999;

        int otpNumber =
                minimum
                        + secureRandom.nextInt(
                        maximum - minimum + 1
                );

        String otp =
                String.valueOf(otpNumber);

        System.out.println(
                "OTP GENERATOR CALLED"
        );

        System.out.println(
                "Generated OTP Length: "
                        + otp.length()
        );

        return otp;
    }
}