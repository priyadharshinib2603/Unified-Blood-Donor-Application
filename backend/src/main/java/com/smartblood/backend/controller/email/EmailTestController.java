package com.smartblood.backend.controller.email;

import com.smartblood.backend.service.email.EmailService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/email-test")
public class EmailTestController {

    private final EmailService emailService;

    public EmailTestController(EmailService emailService) {
        this.emailService = emailService;
    }

    @GetMapping
    public ResponseEntity<String> sendTestEmail(
            @RequestParam String email) {

        emailService.sendEmail(
                email,
                "Smart Blood - Email Test",
                "This is a test email from the Smart Blood Donor application."
        );

        return ResponseEntity.ok(
                "Test email sent successfully."
        );
    }
}