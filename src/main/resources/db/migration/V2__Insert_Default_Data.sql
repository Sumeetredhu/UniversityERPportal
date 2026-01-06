-- Insert Users
INSERT INTO `users_auth` VALUES ('a001','smit','admin','$2a$10$F6rY7yxQlA4eDSxXadonReXPG2E8prBYI5J.8X5nsoWRspZcLxpPa','active','2025-11-27 15:31:40','abc',5,'2025-11-26 09:40:15'),('garv24216','Garv Jain','student','$2a$10$nfYnu8Mfh4JSO60ypMTaUOLFtPBcB7S4gCvx2N4zMhuJ.42qNLOCK','active','2025-11-26 15:05:11',NULL,0,NULL),('INST01','Nikhil Gupta','instructor','$2a$10$Jxp1oh9btTdBCHbfL884Ieq1EL5zOelFtXItXUHlFX.Hq.VqAJgYK','active','2025-11-26 19:34:42',NULL,0,NULL),('parth24404','Parth Kumar','student','$2a$10$gR8xwyolqgGHLueLTPInX.xtfd8/tHmSGbrlJfOwwZXbqi2Ahdbta','active','2025-11-26 19:31:18',NULL,0,NULL),('yash24630','Yash Saxena','student','$2a$10$3wlWLG7Fh5biNutMgM/XL.7omxY4cwy1xKNB94qadhjxjW7bqfxPW','active','2025-11-26 19:16:17',NULL,0,NULL);

-- Insert Instructors
INSERT INTO `instructors` VALUES ('INST_001','CSE','Sambuddho Charavarty','2018-05-17','a001'),('INST01','CSE','Nikhil Gupta','2025-09-07','a001'),('pankaj','CSE','Dr. Pankaj Jalote','2010-02-02','a001'),('payalcIIITD','SSH','Dr. Payal C. Mukherjee','2022-05-20','a001'),('tammamIIITD','ECE','Dr. Tammam Tillu','2009-02-03','a001');

-- Insert Students
INSERT INTO `students` VALUES ('a002',2024610,'CSAI',1,'a001'),('garv24216',2024216,'CSE',2028,'a001'),('parth24404',2024404,'CSB',2028,'a001'),('sumeet24569',2024569,'CSD',2028,'a001'),('vasu24610',2024610,'CSAI',2028,'a001'),('yash24630',2024630,'CSAM',1,'a001');

-- Insert Courses
INSERT INTO `courses` VALUES ('COM101','Communication Skills',4),('CSE121','Discrete Mathematics (DM)',4),('CSE201','Advanced Programming',4),('CSE221','Machine Learning',4),('CSE229','Deep Learning',4),('DES102','Introduction to HCI',4),('ECE111','Digital Circuits',4),('ece250','SnS',4),('MTH101','Linear Algebra',4);

-- Insert Sections
INSERT INTO `sections` VALUES ('sec_test','COM101','payalcIIITD','MWF 11-12:30','300','Monsoon',2025,'2025-11-17'),('SEC-B','ECE111','tammamIIITD','TTh 9:00','200','Monsoon',2024,'2025-11-17'),('SECA_2024','ece250','tammamIIITd','13th August 2024','150','Monsoon 2023',2024,NULL),('SECA_2025','CSE221','pankaj','11th August 2025','220','Monsoon 2025',2025,NULL),('SECB_2024','CSE229','pankaj','14th November 2020','150','Winter 2026',2025,NULL),('SECB_2025','MTH101','tammamIIITd','24th July 20225','300','Monsoon 2025',2025,NULL),('SECTION_A','CSE121','INST01','MW 9:30-11','250','Monsoon',2025,'2025-09-30'),('SECTION_B','CSE201','INST_001','MWF 13-15','200','Fall',2025,'2025-11-25');

-- Insert Enrollments
INSERT INTO `enrollments` VALUES ('E_1','garv24216','SECTION_A','Registered'),('E_2','parth24404','SECTION_A','Registered'),('E100','yash24630','SEC-B','Registered'),('ENR_a002_SECA_2024','a002','SECA_2024','Registered'),('ENR_parth24404_SEC-B','parth24404','SEC-B','Registered'),('ENR_yash24630_sec_test','yash24630','sec_test','Registered'),('ENR_yash24630_SECTION_B','yash24630','SECTION_B','Registered'),('ENR1763042939942','a002','SECB_2024','Registered'),('fresher2024','vasu24610','SECA_2024','Registered');

-- Insert Grades
INSERT INTO `grades` VALUES ('G_07d2caaf','E_1','quiz',87,''),('G_6afeb052','E_1','end-sem',85,''),('G_721b6c2b','E_1','midterm',90,''),('G_862d55c7','E_2','quiz',90,''),('G_d7e9b669','E_2','end-sem',90,''),('G_ecdd969b','E_2','midterm',100,''),('G_FINAL_E_1','E_1','Final',87,'B'),('G_FINAL_E_2','E_2','Final',93,'A');

-- Insert Notifications
INSERT INTO `notifications` VALUES (1,'yash24630','Reminder: The server will be down for maintenance at 10 PM tonight.','2025-11-25 11:17:06',0);

-- Insert Settings
INSERT INTO `settings` VALUES ('TEST3_003','maintenance','OFF');
