package com.example.service;

import com.example.domain.Student;
import com.example.repository.StudentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
@RequiredArgsConstructor
public class StudentService {

    private final StudentRepository studentRepository;

    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    // UPDATED: Added .orElseThrow() to unwrap the Optional
    public Student getStudentById(String studentId) {
        return studentRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("Student not found with id: " + studentId));
    }

    // UPDATED: Added .orElseThrow() to unwrap the Optional
    // Inside your getStudentByUserId method
    public Student getStudentByUserId(String userId) {
        // Correct the method name to match the repository
        return studentRepository.findByUser_UserId(userId)
                .orElseThrow(() -> new RuntimeException("Student not found for user: " + userId));
    }
}