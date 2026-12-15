package com.smartblood.backend.ai.decision;

import com.smartblood.backend.ai.explainable.ExplanationResult;
import com.smartblood.backend.ai.priority.PriorityResult;
import com.smartblood.backend.ai.ranking.RankingResult;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class DecisionResult {

    private PriorityResult priority;

    private List<RankingResult> recommendedDonors;

    private List<ExplanationResult> explanations;

    private String finalDecision;
}