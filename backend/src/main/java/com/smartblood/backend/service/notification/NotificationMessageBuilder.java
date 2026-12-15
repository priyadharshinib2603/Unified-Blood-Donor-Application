package com.smartblood.backend.service.notification;

import com.smartblood.backend.entity.bloodbank.BloodRequest;
import com.smartblood.backend.entity.donor.Donor;
import com.smartblood.backend.entity.hospital.Hospital;
import org.springframework.stereotype.Component;

@Component
public class NotificationMessageBuilder {

    // ==========================================
    // BUILD EMERGENCY BLOOD REQUEST MESSAGE
    // ==========================================

    public String buildEmergencyMessage(
            Donor donor,
            BloodRequest request) {

        // ==========================================
        // Get Hospital Information
        // ==========================================

        Hospital hospital = request.getHospital();

        String hospitalName =
                hospital != null
                        ? hospital.getHospitalName()
                        : "Hospital";


        // ==========================================
        // Build Notification Message
        // ==========================================

        return """
                🚨 EMERGENCY BLOOD REQUEST
                
                Dear %s,
                
                A patient urgently requires %s blood.
                
                Hospital : %s
                
                Units Required : %d
                
                Required Before : %s
                
                Please respond immediately if you are available.
                
                Thank you for saving lives.
                """
                .formatted(
                        donor.getFullName(),
                        request.getBloodGroup(),
                        hospitalName,
                        request.getUnitsRequired(),
                        request.getRequiredBefore()
                );
    }
}