package com.smartblood.backend.ai.ranking;

public final class RankingConstants {

    private RankingConstants() {
    }

    // AI Weightage (Total = 100%)

    public static final double RELIABILITY_WEIGHT = 0.40;

    public static final double RESPONSE_RATE_WEIGHT = 0.25;

    public static final double DISTANCE_WEIGHT = 0.20;

    public static final double DONATION_WEIGHT = 0.10;

    public static final double EMERGENCY_WEIGHT = 0.05;

    // Maximum distance considered for scoring

    public static final double MAX_DISTANCE_KM = 100.0;
}