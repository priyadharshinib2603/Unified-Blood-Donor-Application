package com.smartblood.backend.ai.decision;

public final class DecisionConstants {

    private DecisionConstants() {
    }

    // Maximum donors to recommend
    public static final int MAX_RECOMMENDED_DONORS = 10;

    // Minimum acceptable AI score
    public static final double MINIMUM_SCORE = 50.0;

    // Default search radius
    public static final double DEFAULT_RADIUS = 25.0;
}