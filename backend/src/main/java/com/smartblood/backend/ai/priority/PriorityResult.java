package com.smartblood.backend.ai.priority;

import com.smartblood.backend.entity.bloodbank.BloodRequest;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PriorityResult {

    private BloodRequest bloodRequest;

    private double priorityScore;

    private String decision;
}