
-- CSC584 Individual Assignment 2
-- Student Profile Management System
-- Database: StudentProfilesDB
-- DBMS: Apache Derby
-- Schema: APP

-- Create Profile table
CREATE TABLE APP.Profile (
    studentID VARCHAR(20) NOT NULL,
    name VARCHAR(100) NOT NULL,
    programme VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    hobbies VARCHAR(255) NOT NULL,
    introduction VARCHAR(500) NOT NULL,
    PRIMARY KEY (studentID)
);

-- Sample student profile 1
INSERT INTO APP.Profile
(studentID, name, programme, email, hobbies, introduction)
VALUES (
    'TEST001',
    'Ahmad Hakim',
    'Bachelor of Computer Science',
    'ahmad@example.com',
    'Gaming, Coding, Reading',
    'I am a Computer Science student.'
);

-- Sample student profile 2
INSERT INTO APP.Profile
(studentID, name, programme, email, hobbies, introduction)
VALUES (
    'TEST002',
    'Nur Aina',
    'Bachelor of Information Technology',
    'aina@example.com',
    'Reading, Photography',
    'I am an IT student interested in technology and software development.'
);

-- Display all student profiles
SELECT * FROM APP.Profile;
