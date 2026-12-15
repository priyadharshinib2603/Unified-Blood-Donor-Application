package com.smartblood.backend.ai.explainable;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ExplanationResult {

    private Long donorId;

    private String donorName;

    private double finalScore;

    private List<String> explanations;
}