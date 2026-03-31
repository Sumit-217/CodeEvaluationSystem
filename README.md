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

This project is built using Maven and uses the Cargo plugin to run an embedded Tomcat server. Follow these steps to set up and run the project on any system:

### 1. Prerequisites
- **Java Development Kit (JDK) 11 or higher** installed and added to your system's `PATH`.
- **Apache Maven** installed and added to your system's `PATH`.
- **MySQL Server** installed and running on default port `3306`.
- **Git** installed (to clone the repository).

### 2. Clone the Repository
Open your terminal and clone the project:
```bash
git clone https://github.com/YourUsername/CodeEvaluationSystem.git
cd CodeEvaluationSystem
```

### 3. Database Setup
The application requires a MySQL database named `JAVA` and specific tables.
1. Open your MySQL client (like MySQL Workbench or terminal).
2. Execute the `db_schema.sql` file to create the database and tables.
3. (Optional) Execute the `sample_data.sql` file to populate the database with a default Admin user and some sample data.
4. **Important:** Open `src/main/java/com/aces/util/DatabaseConnection.java` and ensure the database username and password match your local MySQL credentials (default is `root`/`root`).

### 4. Build and Deploy to Tomcat
This project requires a standard Apache Tomcat server (v9.0 or v10.0+) for deployment.
1. Download and extract **Apache Tomcat**.
2. Open a terminal in the project root folder and build the application:
   ```bash
   mvn clean install
   ```
3. Navigate to the `target/` directory. You will find a file named `CodeEvaluationSystem.war`.
4. Copy `CodeEvaluationSystem.war` and paste it into Tomcat's `webapps/` directory (`apache-tomcat/webapps/`).
5. Start Tomcat by running `startup.bat` (Windows) or `./startup.sh` (Mac/Linux) located in Tomcat's `bin/` directory.
6. Tomcat will automatically deploy the `.war` file.

### 5. Access the Application
- **Main App:** Open your browser and go to [http://localhost:8080/CodeEvaluationSystem/](http://localhost:8080/CodeEvaluationSystem/)
- **Seed Challenges:** To quickly load coding challenges into your local database, visit [http://localhost:8080/CodeEvaluationSystem/seed_challenges.jsp](http://localhost:8080/CodeEvaluationSystem/seed_challenges.jsp).

### 6. Default Admin Account
If you ran `sample_data.sql`, you can log in with:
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
