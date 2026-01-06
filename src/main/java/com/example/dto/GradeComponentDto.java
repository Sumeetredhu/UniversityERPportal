package com.example.dto;

import jakarta.validation.constraints.DecimalMax;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class GradeComponentDto {
    @NotBlank
    private String name;
    
    @DecimalMin("0.0")
    private double score;
    
    @DecimalMin("0.0")
    private double maxScore;
    
    @DecimalMin("0.0")
    @DecimalMax("100.0")
    private double weight;
}
