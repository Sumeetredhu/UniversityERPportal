package com.example.repository;

import com.example.domain.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface StudentRepository extends JpaRepository<Student, String> {
    Optional<Student> findByStudentId(String studentId);

    // CHANGED: Use findByUser_UserId to tell JPA to look for the 'userId' field inside the 'User' entity
    Optional<Student> findByUser_UserId(String userId);
}