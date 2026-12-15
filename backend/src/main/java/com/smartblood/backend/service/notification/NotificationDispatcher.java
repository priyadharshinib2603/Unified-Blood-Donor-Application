package com.smartblood.backend.service.notification;

import com.smartblood.backend.entity.donor.Donor;
import org.springframework.stereotype.Service;

@Service
public class NotificationDispatcher {

    public void sendNotification(
            Donor donor,
            String message) {

        System.out.println("--------------------------------");
        System.out.println("Sending notification to:");
        System.out.println(donor.getFullName());
        System.out.println(donor.getPhoneNumber());
        System.out.println(donor.getEmail());
        System.out.println("--------------------------------");
        System.out.println(message);
        System.out.println("--------------------------------");
    }
}