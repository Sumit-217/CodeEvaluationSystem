<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.aces.model.Submission" %>
<%@ page import="com.aces.model.User" %>
<% 
    User user = (User) session.getAttribute("user"); 
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("index.jsp"); 
        return; 
    } 
    List<Submission> submissions = (List<Submission>) request.getAttribute("submissions");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Submissions - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/theme.js"></script>
</head>
<body>
    <nav class="navbar">
        <a href="admin?action=dashboard" class="navbar-brand">ACES ADMIN</a>
        <div class="navbar-nav">
            <a href="admin?action=dashboard">Questions</a>
            <a href="admin?action=view_submissions" style="color: var(--primary);">Submissions</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.5rem 1rem; margin-left: 1rem;">Logout</a>
        </div>
    </nav>

    <div class="container fade-in">
        <div style="margin-bottom: 3rem;">
            <h1>Global Submissions</h1>
            <p class="text-muted">Review solutions submitted by all students across all challenges</p>
        </div>

        <div class="card" style="padding: 1.5rem;">
            <% if(submissions != null && !submissions.isEmpty()) { %>
                <div class="table-container">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Student</th>
                                <th>Challenge</th>
                                <th>Language</th>
                                <th>Status</th>
                                <th>Score</th>
                                <th>Submitted At</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for(Submission s : submissions) { 
                                boolean passed = s.getStatus() != null && s.getStatus().contains("Passed All");
                            %>
                                <tr>
                                    <td><span class="badge" style="background: #f1f5f9; color: #475569;">#<%= s.getSubmissionId() %></span></td>
                                    <td style="font-weight: 600;"><%= s.getStudentName() %></td>
                                    <td class="text-muted"><%= s.getQuestionTitle() %></td>
                                    <td><span style="text-transform: capitalize; font-weight: 500;"><%= s.getLanguage() %></span></td>
                                    <td><span class="badge <%= passed ? "badge-success" : "badge-danger" %>"><%= s.getStatus() %></span></td>
                                    <td style="font-weight: 700;"><%= String.format("%.2f", s.getScore()) %></td>
                                    <td class="text-muted" style="font-size: 0.85rem;"><%= s.getSubmissionTime() %></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <div style="text-align: center; padding: 4rem;">
                    <p class="text-muted">No submissions available to display.</p>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>