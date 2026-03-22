<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.aces.model.User" %>
<% 
    User user = (User) session.getAttribute("user"); 
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("index.jsp"); 
        return; 
    } 
    String questionId = request.getParameter("question_id"); 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Test Cases - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/theme.js"></script>
</head>
<body>
    <nav class="navbar">
        <a href="admin?action=dashboard" class="navbar-brand">ACES ADMIN</a>
        <div class="navbar-nav">
            <a href="admin?action=dashboard">Questions</a>
            <a href="admin?action=view_submissions">Submissions</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.5rem 1rem; margin-left: 1rem;">Logout</a>
        </div>
    </nav>

    <div class="container fade-in" style="max-width: 800px;">
        <div style="margin-bottom: 2.5rem;">
            <div style="display: flex; align-items: center; gap: 1rem;">
                <span class="badge" style="background: var(--primary); color: white; padding: 0.5rem 0.75rem;">Q#<%= questionId %></span>
                <h1 style="margin: 0;">Add Test Case</h1>
            </div>
            <p class="text-muted" style="margin-top: 0.5rem;">Configure input and expected output pairs for evaluation</p>
        </div>

        <% if(request.getParameter("success") != null) { %>
            <div class="alert alert-success">
                <span style="margin-right: 0.75rem;">✨</span>
                Test case added successfully! You can add another one.
            </div>
        <% } %>

        <div class="card">
            <form action="admin" method="POST">
                <input type="hidden" name="action" value="add_testcase">
                <input type="hidden" name="question_id" value="<%= questionId %>">

                <div class="form-group">
                    <label>Input Data (Standard Input)</label>
                    <textarea name="input_data" class="form-control" style="font-family: 'Fira Code', monospace; min-height: 100px; background: #f8fafc;" placeholder="e.g., 5 10"></textarea>
                    <p style="margin-top: 0.5rem; font-size: 0.8rem; color: var(--text-muted);">Leave empty if the program requires no manual input.</p>
                </div>

                <div class="form-group" style="margin-bottom: 2rem;">
                    <label>Expected Output (Standard Output)</label>
                    <textarea name="expected_output" class="form-control" required style="font-family: 'Fira Code', monospace; min-height: 100px; background: #f8fafc;" placeholder="e.g., 15"></textarea>
                    <p style="margin-top: 0.5rem; font-size: 0.8rem; color: var(--text-muted);">The evaluation is strict; make sure there are no unexpected spaces.</p>
                </div>

                <div style="display: flex; gap: 1rem; justify-content: flex-end; align-items: center;">
                    <a href="admin?action=dashboard" class="btn" style="background: white; color: var(--text-main); border: 1px solid #e2e8f0; box-shadow: none;">Done & Finish</a>
                    <button type="submit" class="btn btn-primary" style="padding: 0.75rem 2rem;">Save Test Case</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>