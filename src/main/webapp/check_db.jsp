<%@ page import="java.sql.*" %>
<%@ page import="com.aces.util.DatabaseConnection" %>
<html>
<head>
    <title>Database Connectivity Test</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
    </style>
</head>
<body>
    <h2>MySQL Database Connectivity Check</h2>
    <%
        Connection conn = null;
        try {
            // Test connection using the DatabaseConnection utility
            conn = DatabaseConnection.getConnection();
            if (conn != null) {
                out.println("<p class='success'>✅SUCCESS: Successfully connected to the MySQL Database (JAVA)!</p>");
            } else {
                out.println("<p class='error'>❌FAILED: Connection returned null.</p>");
            }
        } catch (Exception e) {
            out.println("<p class='error'>❌FAILED: Error connecting to MySQL.</p>");
            out.println("<p><b>Error Details:</b> " + e.getMessage() + "</p>");
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (SQLException e) { }
            }
        }
    %>
</body>
</html>
