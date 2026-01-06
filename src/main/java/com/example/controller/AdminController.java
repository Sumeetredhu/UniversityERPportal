package com.example.controller;

import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin")
@SecurityRequirement(name = "bearerAuth")
public class AdminController {

    @GetMapping("/maintenance")
    public ResponseEntity<Boolean> getMaintenanceMode() {
        return ResponseEntity.ok(false);
    }
}