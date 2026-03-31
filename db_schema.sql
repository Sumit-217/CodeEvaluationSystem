CREATE DATABASE IF NOT EXISTS JAVA;
USE JAVA;

CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'student') NOT NULL
);

CREATE TABLE Questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    input_format TEXT NOT NULL,
    output_format TEXT NOT NULL,
    total_marks INT NOT NULL
);

CREATE TABLE TestCases (
    testcase_id INT AUTO_INCREMENT PRIMARY KEY,
    question_id INT,
    input_data TEXT NOT NULL,
    expected_output TEXT NOT NULL,
    FOREIGN KEY (question_id) REFERENCES Questions(question_id) ON DELETE CASCADE
);

CREATE TABLE Submissions (
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    question_id INT,
    submitted_code TEXT NOT NULL,
    score DECIMAL(5,2),
    status VARCHAR(50), -- E.g., 'Compilation Error', 'Runtime Error', 'Passed', 'Failed'
    language VARCHAR(50) DEFAULT 'java',
    submission_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES Questions(question_id) ON DELETE CASCADE
);

-- Insert a default admin account
INSERT INTO Users (name, email, password, role) VALUES ('Admin', 'admin@aces.com', 'admin123', 'admin');
