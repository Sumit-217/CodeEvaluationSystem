# Automated Code Evaluation System

A full-stack Java web application where students can submit programming solutions. The system automatically compiles, executes, evaluates, and assigns marks based on predefined test cases.

## Technology Stack
- **Backend:** Java (Servlets + JSP)
- **Database:** MySQL (JDBC)
- **Frontend:** HTML, CSS, JavaScript (Vanilla)
- **Server:** Apache Tomcat
- **Project Structure:** Maven Web Application

## Core Working & Code Flow

### 1. Database Initialization
The `db_schema.sql` contains the tables: `Users`, `Questions`, `TestCases`, and `Submissions`. It must be executed in MySQL before running the application.

### 2. User Authentication (AuthServlet)
Users register/login as either `admin` or `student`. The application verifies credentials against the `Users` table and establishes a session.

### 3. Admin Capabilities (AdminServlet)
- **Add Question:** Admins can create coding problems specifying the title, description, input/output formats, and total marks.
- **Add Test Cases:** After creating a question, admins add test cases (Input Data and Expected Output).
- **View Submissions:** Admins can view all student submissions and their statuses.

### 4. Student Capabilities (StudentServlet)
- **View Questions:** Students see a dashboard of available programming questions.
- **Code Submission:** Students write Java code in a web IDE (textarea) and submit it for a particular question.

### 5. Automated Code Evaluation Engine (CodeEvaluator)
When a student submits code, the `StudentServlet` sends the request to the `CodeEvaluator` utility. The evaluation engine performs the following:
1. **File Creation:** Saves the submitted Java code into a temporary file on the server (e.g., `Solution.java`).
2. **Compilation:** Uses `ProcessBuilder` to execute `javac Solution.java`. If errors occur, it returns a "Compilation Error" result.
3. **Execution & Timeout:** If compilation succeeds, it fetches all test cases for the question from the database. It then executes `java Solution` for each test case. A **3-second timeout** is applied to prevent infinite loops.
4. **Input/Output Handling:** It feeds `Input Data` to the process via `OutputStream` and reads the output via `InputStream`.
5. **Comparison:** The captured output is trimmed and compared strictly against the `Expected Output`.
6. **Scoring:** Markings are calculated as `(passed_testcases / total_testcases) * total_marks`.
7. **Cleanup:** Temporary `.java` and `.class` files are deleted automatically for security and storage efficiency.
8. **Result Saving:** The detailed result (Score, Status, Passed/Failed count) is stored in the `Submissions` table.

## Setup & Run Instructions

1. **Prerequisites**
   - Ensure you have **Java 11+**, **Maven**, and **MySQL** installed.
   - Ensure `javac` is in your system's PATH.

2. **Database Setup**
   - Open your MySQL terminal/workbench.
   - Run the commands in `db_schema.sql` to create the `JAVA` database and required tables.
   - Ensure the database user/password in `DatabaseConnection.java` matches your configuration (default is `root`/`root`).

3. **Build the Project**
   - Open a terminal in the project root folder.
   - Run: `mvn clean install`
   - This will generate `CodeEvaluationSystem.war` in the `target/` folder.

4. **Run on Tomcat**
   - Deploy the `.war` file to your **Apache Tomcat (v9+)** server.
   - Access the app at: `http://localhost:8080/CodeEvaluationSystem`

4. **Default Admin Account**
   - **Email**: `admin@aces.com`
   - **Password**: `admin123`

## Directory Structure
- `src/main/java/com/aces/model/`: Data objects matching DB tables.
- `src/main/java/com/aces/dao/`: Database access classes handling queries.
- `src/main/java/com/aces/controller/`: Servlets managing HTTP requests and routing.
- `src/main/java/com/aces/engine/`: Core logic for compiling and running Java code securely.
- `src/main/java/com/aces/util/`: DB connection utilities.
- `src/main/webapp/`: JSP pages, CSS and configuration (web.xml).

---
Developed as a complete B.Tech 4th-semester Java PBL project.
