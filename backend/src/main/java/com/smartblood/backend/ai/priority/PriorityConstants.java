package com.smartblood.backend.ai.priority;

public final class PriorityConstants {

    private PriorityConstants() {
    }

    // Weightages (Total = 100%)

    public static final double PATIENT_CONDITION_WEIGHT = 0.35;

    public static final double URGENCY_LEVEL_WEIGHT = 0.30;

    public static final double TIME_REMAINING_WEIGHT = 0.20;

    public static final double BLOOD_UNITS_WEIGHT = 0.10;

    public static final double EMERGENCY_WEIGHT = 0.05;

    // Time Thresholds (Hours)

    public static final int CRITICAL_HOURS = 2;

    public static final int HIGH_HOURS = 6;

    public static final int MEDIUM_HOURS = 24;
}