<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.aces.model.User" %>
<% 
    User user = (User) session.getAttribute("user"); 
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("index.jsp"); 
        return; 
    } 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Challenge - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/theme.js"></script>
</head>
<body>
    <nav class="navbar">
        <a href="admin?action=dashboard" class="navbar-brand">ACES ADMIN</a>
        <div class="navbar-nav">
            <a href="admin?action=dashboard" style="color: var(--primary);">Questions</a>
            <a href="admin?action=view_submissions">Submissions</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.5rem 1rem; margin-left: 1rem;">Logout</a>
        </div>
    </nav>

    <div class="container fade-in" style="max-width: 800px;">
        <div style="margin-bottom: 2.5rem;">
            <h1>Create New Challenge</h1>
            <p class="text-muted">Define the problem details and evaluation marks</p>
        </div>

        <div class="card">
            <form action="admin" method="POST">
                <input type="hidden" name="action" value="add_question">

                <div class="form-group">
                    <label>Title</label>
                    <input type="text" name="title" class="form-control" required placeholder="e.g., Array Summation">
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <textarea name="description" class="form-control" required placeholder="Write the problem statement here..." style="min-height: 200px;"></textarea>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem;">
                    <div class="form-group">
                        <label>Input Format</label>
                        <textarea name="input_format" class="form-control" required placeholder="Describe the expected input..."></textarea>
                    </div>
                    <div class="form-group">
                        <label>Output Format</label>
                        <textarea name="output_format" class="form-control" required placeholder="Describe the expected output..."></textarea>
                    </div>
                </div>

                <div class="form-group" style="max-width: 200px;">
                    <label>Total Marks</label>
                    <input type="number" name="total_marks" class="form-control" required min="1" max="100" value="10">
                </div>

                <div style="margin-top: 2.5rem; display: flex; gap: 1rem; justify-content: flex-end;">
                    <a href="admin?action=dashboard" class="btn" style="background: white; color: var(--text-main); border: 1px solid #e2e8f0; box-shadow: none;">Cancel</a>
                    <button type="submit" class="btn btn-success" style="padding: 0.75rem 2rem;">Save & Add Test Cases</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>