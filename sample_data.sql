USE JAVA;

-- Clear existing data if necessary (optional)
-- DELETE FROM TestCases;
-- DELETE FROM Questions;

-- ==========================================
-- QUESTION 1: Even or Odd
-- ==========================================
INSERT INTO Questions (title, description, input_format, output_format, total_marks) 
VALUES (
    'Even or Odd', 
    'Write a Java program that reads a single integer from standard input and prints "Even" if the number is even, and "Odd" if the number is odd.', 
    'A single integer N.', 
    'The string "Even" or "Odd".', 
    10
);

-- Get the auto-incremented question_id for Q1
SET @q1_id = LAST_INSERT_ID();

-- Add Test Cases for Q1
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q1_id, '4', 'Even');
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q1_id, '7', 'Odd');
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q1_id, '0', 'Even');
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q1_id, '-3', 'Odd');


-- ==========================================
-- QUESTION 2: Add Two Numbers
-- ==========================================
INSERT INTO Questions (title, description, input_format, output_format, total_marks) 
VALUES (
    'Add Two Numbers', 
    'Write a Java program that reads two integers separated by a space and prints their sum.', 
    'Two integers A and B separated by a space.', 
    'A single integer representing A + B.', 
    15
);

SET @q2_id = LAST_INSERT_ID();

-- Add Test Cases for Q2
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q2_id, '5 10', '15');
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q2_id, '-5 5', '0');
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q2_id, '100 200', '300');


-- ==========================================
-- QUESTION 3: Find the Maximum Element
-- ==========================================
INSERT INTO Questions (title, description, input_format, output_format, total_marks) 
VALUES (
    'Find Maximum', 
    'Write a Java program that first reads an integer N (the number of elements), followed by N integers. Print the maximum integer among them.', 
    'First line: N. Second line: N space-separated integers.', 
    'A single integer representing the maximum value.', 
    20
);

SET @q3_id = LAST_INSERT_ID();

-- Add Test Cases for Q3
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q3_id, '5\n1 4 2 8 5', '8');
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q3_id, '3\n-10 -5 -20', '-5');
INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (@q3_id, '1\n42', '42');
