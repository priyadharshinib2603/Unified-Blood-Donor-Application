package com.smartblood.backend.ai.location;

public final class GeoConstants {

    private GeoConstants() {
        // Prevent instantiation
    }

    // Earth's radius in kilometers
    public static final double EARTH_RADIUS_KM = 6371.0;

    // Default search radius (km)
    public static final double DEFAULT_SEARCH_RADIUS = 25.0;

    // Maximum allowed search radius (km)
    public static final double MAX_SEARCH_RADIUS = 100.0;

    // Minimum allowed search radius (km)
    public static final double MIN_SEARCH_RADIUS = 1.0;
}