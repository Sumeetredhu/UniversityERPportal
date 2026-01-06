-- Create users_auth table
CREATE TABLE IF NOT EXISTS `users_auth` (
  `user_id` varchar(30) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `password_hash` varchar(200) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `last_login` varchar(50) DEFAULT NULL,
  `password_history` varchar(100) DEFAULT NULL,
  `failed_attempts` int DEFAULT '0',
  `lockout_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create students table
CREATE TABLE IF NOT EXISTS `students` (
  `student_id` varchar(30) NOT NULL,
  `role_no` int DEFAULT NULL,
  `programme` varchar(30) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `user_id` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  KEY `FK_Students` (`user_id`),
  CONSTRAINT `FK_Students` FOREIGN KEY (`user_id`) REFERENCES `users_auth` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create instructors table
CREATE TABLE IF NOT EXISTS `instructors` (
  `instructor_id` varchar(30) NOT NULL,
  `department` varchar(30) DEFAULT NULL,
  `instructor_name` varchar(50) DEFAULT NULL,
  `date_joining` varchar(50) DEFAULT NULL,
  `user_id` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`instructor_id`),
  KEY `FK_instructors` (`user_id`),
  CONSTRAINT `FK_instructors` FOREIGN KEY (`user_id`) REFERENCES `users_auth` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create courses table
CREATE TABLE IF NOT EXISTS `courses` (
  `course_id` varchar(30) NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `credits` int DEFAULT NULL,
  PRIMARY KEY (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create sections table
CREATE TABLE IF NOT EXISTS `sections` (
  `section_id` varchar(30) NOT NULL,
  `course_id` varchar(30) DEFAULT NULL,
  `instructor_id` varchar(30) DEFAULT NULL,
  `day_time` varchar(30) DEFAULT NULL,
  `capacity` varchar(30) DEFAULT NULL,
  `semester` varchar(30) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `drop_deadline` date DEFAULT NULL,
  PRIMARY KEY (`section_id`),
  KEY `FK_section_1` (`course_id`),
  KEY `FK_section_2` (`instructor_id`),
  CONSTRAINT `FK_section_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `FK_section_2` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`instructor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create enrollments table
CREATE TABLE IF NOT EXISTS `enrollments` (
  `enrollment_id` varchar(30) NOT NULL,
  `student_id` varchar(30) DEFAULT NULL,
  `section_id` varchar(30) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`enrollment_id`),
  KEY `FK_enrollement_1` (`student_id`),
  KEY `FK_enrollement_2` (`section_id`),
  CONSTRAINT `FK_enrollement_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `FK_enrollement_2` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create grades table
CREATE TABLE IF NOT EXISTS `grades` (
  `grade_id` varchar(30) NOT NULL,
  `enrollment_id` varchar(30) DEFAULT NULL,
  `component` varchar(50) DEFAULT NULL,
  `score` int DEFAULT NULL,
  `final_grade` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`grade_id`),
  KEY `FK_grades` (`enrollment_id`),
  CONSTRAINT `FK_grades` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create notifications table
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_read` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create settings table
CREATE TABLE IF NOT EXISTS `settings` (
  `setting_id` varchar(30) NOT NULL,
  `key_data` varchar(30) DEFAULT NULL,
  `value_data` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`setting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
