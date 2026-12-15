package com.smartblood.backend.ai.compatibility;

import com.smartblood.backend.enums.donor.BloodGroup;
import org.springframework.stereotype.Component;

import java.util.EnumMap;
import java.util.EnumSet;
import java.util.Map;
import java.util.Set;

@Component
public class CompatibilityEngine {

    private static final Map<BloodGroup, Set<BloodGroup>> COMPATIBILITY_MAP =
            new EnumMap<>(BloodGroup.class);

    static {

        COMPATIBILITY_MAP.put(
                BloodGroup.O_NEGATIVE,
                EnumSet.allOf(BloodGroup.class)
        );

        COMPATIBILITY_MAP.put(
                BloodGroup.O_POSITIVE,
                EnumSet.of(
                        BloodGroup.O_POSITIVE,
                        BloodGroup.A_POSITIVE,
                        BloodGroup.B_POSITIVE,
                        BloodGroup.AB_POSITIVE
                )
        );

        COMPATIBILITY_MAP.put(
                BloodGroup.A_NEGATIVE,
                EnumSet.of(
                        BloodGroup.A_NEGATIVE,
                        BloodGroup.A_POSITIVE,
                        BloodGroup.AB_NEGATIVE,
                        BloodGroup.AB_POSITIVE
                )
        );

        COMPATIBILITY_MAP.put(
                BloodGroup.A_POSITIVE,
                EnumSet.of(
                        BloodGroup.A_POSITIVE,
                        BloodGroup.AB_POSITIVE
                )
        );

        COMPATIBILITY_MAP.put(
                BloodGroup.B_NEGATIVE,
                EnumSet.of(
                        BloodGroup.B_NEGATIVE,
                        BloodGroup.B_POSITIVE,
                        BloodGroup.AB_NEGATIVE,
                        BloodGroup.AB_POSITIVE
                )
        );

        COMPATIBILITY_MAP.put(
                BloodGroup.B_POSITIVE,
                EnumSet.of(
                        BloodGroup.B_POSITIVE,
                        BloodGroup.AB_POSITIVE
                )
        );

        COMPATIBILITY_MAP.put(
                BloodGroup.AB_NEGATIVE,
                EnumSet.of(
                        BloodGroup.AB_NEGATIVE,
                        BloodGroup.AB_POSITIVE
                )
        );

        COMPATIBILITY_MAP.put(
                BloodGroup.AB_POSITIVE,
                EnumSet.of(
                        BloodGroup.AB_POSITIVE
                )
        );
    }

    public boolean isCompatible(BloodGroup donor, BloodGroup recipient) {

        return COMPATIBILITY_MAP
                .getOrDefault(donor, EnumSet.noneOf(BloodGroup.class))
                .contains(recipient);
    }

}