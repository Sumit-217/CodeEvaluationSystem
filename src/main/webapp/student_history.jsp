<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.aces.model.Submission" %>
<%@ page import="com.aces.model.User" %>
<% 
    User user = (User) session.getAttribute("user"); 
    if (user == null || !"student".equals(user.getRole())) {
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
    <title>My Account - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/theme.js"></script>
</head>
<body>
    <nav class="navbar">
        <a href="student?action=dashboard" class="navbar-brand">ACES DASHBOARD</a>
        <div class="navbar-nav">
            <a href="student?action=dashboard">Challenges</a>
            <a href="student?action=history" style="color: var(--primary);">My Submissions</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.5rem 1rem; margin-left: 1rem;">Logout</a>
        </div>
    </nav>

    <div class="container fade-in">
        <div style="margin-bottom: 3rem;">
            <h1>Submission History</h1>
            <p class="text-muted">Track your progress and review your past solutions</p>
        </div>

        <div class="card" style="padding: 1.5rem;">
            <% if(submissions != null && !submissions.isEmpty()) { %>
                <div class="table-container">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Date & Time</th>
                                <th>Question ID</th>
                                <th>Language</th>
                                <th>Status</th>
                                <th>Score</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for(Submission s : submissions) { 
                                boolean passed = s.getStatus() != null && s.getStatus().contains("Passed All");
                            %>
                                <tr>
                                    <td class="text-muted"><%= s.getSubmissionTime() %></td>
                                    <td><span class="badge" style="background: #f1f5f9; color: #475569;">#<%= s.getQuestionId() %></span></td>
                                    <td><span style="text-transform: capitalize; font-weight: 500;"><%= s.getLanguage() %></span></td>
                                    <td><span class="badge <%= passed ? "badge-success" : "badge-danger" %>"><%= s.getStatus() %></span></td>
                                    <td style="font-weight: 700;"><%= s.getScore() %></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <div style="text-align: center; padding: 4rem;">
                    <div style="font-size: 3rem; margin-bottom: 1rem;">📊</div>
                    <p class="text-muted" style="font-size: 1.1rem;">You haven't submitted any solutions yet.</p>
                    <a href="student?action=dashboard" class="btn btn-primary" style="margin-top: 1.5rem;">Solve Your First Challenge</a>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>