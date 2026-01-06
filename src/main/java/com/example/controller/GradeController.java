package com.example.controller;

import com.example.dto.GradeComponentDto;
import com.example.service.GradeCalculationService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/grades")
@RequiredArgsConstructor
@SecurityRequirement(name = "bearerAuth")
public class GradeController {

    private final GradeCalculationService gradeService;

    @PostMapping("/calculate")
    public ResponseEntity<Map<String, Object>> calculate(@RequestBody List<GradeComponentDto> components) {
        double finalScore = gradeService.calculateFinalScore(components);
        String letterGrade = gradeService.determineLetterGrade(finalScore);

        return ResponseEntity.ok(Map.of(
                "finalScore", finalScore,
                "letterGrade", letterGrade
        ));
    }
}