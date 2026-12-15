package com.smartblood.backend.enums.common;

public enum NotificationType {

    // ==========================================
    // Blood Request Notifications
    // ==========================================

    EMERGENCY_REQUEST,
    REQUEST_ACCEPTED,
    REQUEST_REJECTED,
    REQUEST_COMPLETED,

    // ==========================================
    // Blood Inventory Notifications
    // ==========================================

    LOW_STOCK,
    BLOOD_EXPIRING,

    // ==========================================
    // Donation Notifications
    // ==========================================

    DONATION_REMINDER,
    DONATION_SCHEDULED,
    DONATION_COMPLETED,

    // ==========================================
    // Account Notifications
    // ==========================================

    ACCOUNT_VERIFIED,
    ACCOUNT_APPROVED,
    ACCOUNT_REJECTED,

    // ==========================================
    // General Notifications
    // ==========================================

    GENERAL
}