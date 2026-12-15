package com.smartblood.backend.ai.ranking;

import com.smartblood.backend.entity.donor.Donor;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class RankingResult {

    private Donor donor;

    private double score;
}