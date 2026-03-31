# Automated Code Evaluation System (ACES) - Project Overview

This documentation provides a comprehensive overview of the Automated Code Evaluation System, designed for programming courses to automate the submission and grading process.

## 1. Technology Stack

| Component | Technology | Description |
| :--- | :--- | :--- |
| **Frontend** | HTML5, CSS3, JavaScript | Modern, responsive UI using Vanilla JS for dynamic interactions. |
| **Backend** | Java (Jakarta EE) | Servlets and JSP (JavaServer Pages) for server-side logic and page rendering. |
| **Database** | MySQL | Relational database for persistent storage of users, questions, and results. |
| **Build Tool** | Apache Maven | Manages dependencies and the build lifecycle. |
| **Servlet Container** | Apache Tomcat 10 | The application server used to deploy and run the web application. |
| **Connectivity** | JDBC | Java Database Connectivity for interacting with MySQL. |

---

## 2. Database Architecture

The system uses a relational schema with four primary tables:

1.  **`Users`**: Stores user profiles, credentials, and roles (`admin` vs `student`).
2.  **`Questions`**: Contains programming challenges, descriptions, input/output formats, and marks.
3.  **`TestCases`**: Hidden tests for each question used for automated grading.
4.  **`Submissions`**: Tracks student attempts, including the code, score, status (e.g., 'Passed', 'Compilation Error'), and language used.

---

## 3. System Workflow

### Admin Workflow
1.  **Login**: Access the admin dashboard.
2.  **Manage Challenges**: Create, Edit, or Delete programming questions.
3.  **Add Test Cases**: Define input data and expected output for each challenge.
4.  **Monitor Progress**: View all student submissions and performance metrics.

### Student Workflow
1.  **Login**: Access the student dashboard.
2.  **Select Challenge**: Browse available programming problems.
3.  **Solve & Submit**: Write code in the web editor (supporting Java, Python, C, C++) and submit.
4.  **Instant Feedback**: View the evaluation result, including score and any errors.

---

## 4. How It Works: The Evaluation Engine

The core of the system is the **`CodeEvaluator`** engine. When a student submits code:

1.  **Environment Setup**: The system creates a secure, temporary directory for the submission.
2.  **File Creation**: The submitted code is written to a source file (e.g., `Solution.java` or `solution.py`).
3.  **Compilation (if needed)**: For compiled languages (Java, C, C++), the engine uses `ProcessBuilder` to trigger the respective compiler (`javac`, `gcc`, `g++`).
4.  **Execution & Sandboxing**:
    -   The engine runs the code in a separate process.
    -   A **3-second timeout** is enforced to prevent infinite loops or system hangs.
    -   Standard Input (stdin) is fed from the `TestCases` table.
5.  **Output Comparison**: The engine captures the Standard Output (stdout), trims whitespace, and compares it against the `Expected Output`.
6.  **Scoring Utility**: Scores are calculated based on the percentage of passed test cases.
7.  **Cleanup**: All temporary files are deleted immediately after evaluation to ensure security and manage storage.

---

## 5. Key Features for Presentation
-   **Multi-Language Support**: Unlike basic systems, ACES supports Java, Python, C, and C++.
-   **Automated Grading**: Eliminates manual effort for instructors.
-   **Secure Execution**: Processes are isolated with timeouts for safety.
-   **Scalable Architecture**: Built using standard MVC patterns (Model-View-Controller) for easy maintenance.
