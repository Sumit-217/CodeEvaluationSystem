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
    <script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
    <script src="js/three-scenes.js" defer></script>
</head>
<body>
    <div id="three-bg"></div>

    <nav class="navbar fade-in">
        <a href="admin?action=dashboard" class="navbar-brand">
            <span style="font-size: 1.5rem;">⚙️</span> ADMIN PANEL
        </a>
        <div class="navbar-nav">
             <span style="font-weight: 700; color: var(--text-main); font-size: 0.8rem; text-transform: uppercase;">Identity: <%= user.getName() %></span>
            <a href="admin?action=dashboard">QUESTIONS</a>
            <a href="admin?action=view_submissions" style="color: var(--primary);">RECORDS</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.4rem 1rem; font-size: 0.75rem;">TERMINATE</a>
        </div>
    </nav>

    <div class="container fade-in">
        <div style="margin-bottom: 3.5rem;">
            <h1 style="font-size: 2.5rem; letter-spacing: -2px; text-transform: uppercase;">Global Submissions</h1>
            <p class="text-muted" style="font-weight: 600; font-size: 0.85rem;">REVIEW CROSS-NODE CHALLENGE EVALUATION LOGS</p>
        </div>

        <div class="card" style="padding: 1.5rem;">
            <% if(submissions != null && !submissions.isEmpty()) { %>
                <div class="table-container" style="border-color: #222;">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>LOG-ID</th>
                                <th>STUDENT</th>
                                <th>DATA NODE</th>
                                <th>PROTO</th>
                                <th>STATUS</th>
                                <th>SCORE</th>
                                <th>TIMESTAMP</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for(Submission s : submissions) { 
                                boolean passed = s.getStatus() != null && s.getStatus().contains("Passed All");
                            %>
                                <tr>
                                    <td><span class="badge" style="background: #1a1a1a;">#<%= s.getSubmissionId() %></span></td>
                                    <td style="font-weight: 700; color: var(--text-main);"><%= s.getStudentName() %></td>
                                    <td class="text-muted" style="font-weight: 600;"><%= s.getQuestionTitle() %></td>
                                    <td><span class="badge" style="background: #222; font-size: 0.65rem;"><%= s.getLanguage().toUpperCase() %></span></td>
                                    <td><span class="badge <%= passed ? "badge-success" : "badge-danger" %>"><%= s.getStatus().toUpperCase() %></span></td>
                                    <td style="font-weight: 800; color: var(--primary);"><%= String.format("%.2f", s.getScore()) %></td>
                                    <td class="text-muted" style="font-size: 0.75rem; font-weight: 600;"><%= s.getSubmissionTime() %></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <div style="text-align: center; padding: 5rem;">
                    <p class="text-muted" style="font-size: 1.1rem; font-weight: 600;">NO EVALUATION LOGS DETECTED IN THE ARCHIVE.</p>
                </div>
            <% } %>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            if (window.aces3D) {
                window.aces3D.initBackground('three-bg');
            }
        });
    </script>
</body>
</html>