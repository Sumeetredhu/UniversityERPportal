package com.example.domain;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Table(name = "students")
@Data
public class Student {
    @Id
    @Column(name = "student_id")
    private String studentId;

    @Column(name = "role_no") // FIXED: Your SQL says 'role_no'
    private int rollNo;

    @Column(name = "programme")
    private String programme;

    @Column(name = "year")
    private int year;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "user_id")
    private User user;
}