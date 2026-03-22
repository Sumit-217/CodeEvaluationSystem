<%@ page import="java.sql.*" %>
<%@ page import="com.aces.util.DatabaseConnection" %>
<html>
<head>
    <title>Seed Challenges</title>
    <style>body { font-family: Arial; padding: 20px; } .success { color: green; font-weight: bold; }</style>
    <script src="js/theme.js"></script>
</head>
<body>
    <h2>Seeding More Challenges...</h2>
    <%
        Connection conn = null;
        PreparedStatement qStmt = null;
        PreparedStatement tStmt = null;
        ResultSet rs = null;
        try {
            conn = DatabaseConnection.getConnection();
            conn.setAutoCommit(false); // transaction
            
            String insertQuestion = "INSERT INTO Questions (title, description, input_format, output_format, total_marks) VALUES (?, ?, ?, ?, ?)";
            String insertTestCase = "INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (?, ?, ?)";
            
            qStmt = conn.prepareStatement(insertQuestion, Statement.RETURN_GENERATED_KEYS);
            tStmt = conn.prepareStatement(insertTestCase);
            
            // CHALLENGE 1: Factorial
            qStmt.setString(1, "Calculate Factorial");
            qStmt.setString(2, "Write a program that receives a single integer N and prints the factorial of N (N!).");
            qStmt.setString(3, "A single integer N (0 <= N <= 12).");
            qStmt.setString(4, "A single integer representing N!.");
            qStmt.setInt(5, 10);
            qStmt.executeUpdate();
            
            rs = qStmt.getGeneratedKeys();
            if (rs.next()) {
                int qId = rs.getInt(1);
                String[][] tc1 = { {"5", "120"}, {"0", "1"}, {"3", "6"}, {"10", "3628800"} };
                for (String[] tc : tc1) {
                    tStmt.setInt(1, qId);
                    tStmt.setString(2, tc[0]);
                    tStmt.setString(3, tc[1]);
                    tStmt.executeUpdate();
                }
            }
            
            // CHALLENGE 2: Palindrome String
            qStmt.setString(1, "Palindrome String");
            qStmt.setString(2, "Write a program that reads a single word and prints 'True' if it reads the same backwards, and 'False' otherwise (case-sensitive).");
            qStmt.setString(3, "A single continuous string without spaces.");
            qStmt.setString(4, "'True' or 'False'.");
            qStmt.setInt(5, 15);
            qStmt.executeUpdate();
            
            rs = qStmt.getGeneratedKeys();
            if (rs.next()) {
                int qId = rs.getInt(1);
                String[][] tc2 = { {"racecar", "True"}, {"hello", "False"}, {"madam", "True"}, {"Java", "False"} };
                for (String[] tc : tc2) {
                    tStmt.setInt(1, qId);
                    tStmt.setString(2, tc[0]);
                    tStmt.setString(3, tc[1]);
                    tStmt.executeUpdate();
                }
            }
            
            // CHALLENGE 3: Reverse Array
            qStmt.setString(1, "Reverse Array");
            qStmt.setString(2, "Write a program that reads an integer N followed by N space-separated integers on the next line. Print the integers in perfectly reversed order separated by spaces.");
            qStmt.setString(3, "First line: N\\nSecond line: N space-separated integers.");
            qStmt.setString(4, "A single line of reversed space-separated integers.");
            qStmt.setInt(5, 20);
            qStmt.executeUpdate();
            
            rs = qStmt.getGeneratedKeys();
            if (rs.next()) {
                int qId = rs.getInt(1);
                String[][] tc3 = { 
                    {"5\n1 2 3 4 5", "5 4 3 2 1"}, 
                    {"3\n10 20 30", "30 20 10"}, 
                    {"1\n42", "42"} 
                };
                for (String[] tc : tc3) {
                    tStmt.setInt(1, qId);
                    tStmt.setString(2, tc[0]);
                    tStmt.setString(3, tc[1]);
                    tStmt.executeUpdate();
                }
            }
            
            conn.commit();
            out.println("<p class='success'>✅ Successfully added 3 new challenges (Factorial, Palindrome, Reverse Array) and 11 test cases to the database!</p>");
        } catch (Exception e) {
            if (conn != null) conn.rollback();
            out.println("<p style='color:red;'>FAILED: " + e.getMessage() + "</p>");
        } finally {
            if (rs != null) rs.close();
            if (qStmt != null) qStmt.close();
            if (tStmt != null) tStmt.close();
            if (conn != null) conn.close();
        }
    %>
</body>
</html>
