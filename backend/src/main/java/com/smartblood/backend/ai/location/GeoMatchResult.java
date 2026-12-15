package com.smartblood.backend.ai.location;

import com.smartblood.backend.entity.donor.Donor;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class GeoMatchResult {

    private Donor donor;

    private double distance;

    private boolean withinRadius;
}