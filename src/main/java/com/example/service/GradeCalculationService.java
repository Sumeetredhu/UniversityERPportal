package com.example.service;

import com.example.dto.GradeComponentDto;
import lombok.Data;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class GradeCalculationService {

    public double calculateFinalScore(List<GradeComponentDto> components) {
        double totalWeightedScore = 0;
        double totalWeight = 0;

        for (GradeComponentDto component : components) {
            double normalizedScore = component.getScore() / component.getMaxScore();
            totalWeightedScore += normalizedScore * component.getWeight();
            totalWeight += component.getWeight();
        }

        if (totalWeight == 0) return 0;
        
        // Return total calculated score
        return totalWeightedScore;
    }

    public String determineLetterGrade(double finalScore) {
        if (finalScore >= 90) return "A";
        if (finalScore >= 80) return "B";
        if (finalScore >= 70) return "C";
        if (finalScore >= 60) return "D";
        return "F";
    }
}
