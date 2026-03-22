<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.aces.model.Question" %>
<%@ page import="com.aces.model.User" %>
<% 
    User user = (User) session.getAttribute("user"); 
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("index.jsp"); 
        return; 
    } 
    List<Question> questions = (List<Question>) request.getAttribute("questions");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/theme.js"></script>
</head>
<body>
    <nav class="navbar">
        <a href="admin?action=dashboard" class="navbar-brand">ACES ADMIN</a>
        <div class="navbar-nav">
            <span style="font-weight: 600; color: var(--text-main); margin-right: 1rem;">Admin: <%= user.getName() %></span>
            <a href="admin?action=dashboard" style="color: var(--primary);">Questions</a>
            <a href="admin?action=view_submissions">Submissions</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.5rem 1rem; margin-left: 1rem;">Logout</a>
        </div>
    </nav>

    <div class="container fade-in">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2.5rem;">
            <div>
                <h1>Programming Questions</h1>
                <p class="text-muted">Manage the challenges available for students</p>
            </div>
            <a href="add_question.jsp" class="btn btn-success">
                <span style="margin-right: 0.5rem;">+</span> Add Question
            </a>
        </div>

        <div class="card" style="padding: 1.5rem;">
            <% if(questions != null && !questions.isEmpty()) { %>
                <div class="table-container">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Title</th>
                                <th>Total Marks</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for(Question q : questions) { %>
                                <tr>
                                    <td><span class="badge" style="background: #f1f5f9; color: #475569;">#<%= q.getQuestionId() %></span></td>
                                    <td style="font-weight: 600; color: var(--text-main);"><%= q.getTitle() %></td>
                                    <td><strong><%= q.getTotalMarks() %></strong></td>
                                    <td style="display: flex; gap: 0.75rem;">
                                        <a href="add_testcase.jsp?question_id=<%= q.getQuestionId() %>" class="btn btn-success" style="padding: 0.4rem 0.8rem; font-size: 0.85rem;">Test Cases</a>
                                        <a href="admin?action=delete_question&id=<%= q.getQuestionId() %>" class="btn btn-danger" style="padding: 0.4rem 0.8rem; font-size: 0.85rem;" onclick="return confirm('Delete this question and all its test cases?')">Delete</a>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <div style="text-align: center; padding: 3rem;">
                    <p class="text-muted" style="font-size: 1.1rem;">No questions found. Start by adding your first challenge!</p>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>