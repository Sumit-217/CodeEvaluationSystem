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
    <script src="https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.1/vanilla-tilt.min.js"></script>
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
            <a href="admin?action=dashboard" style="color: var(--primary);">QUESTIONS</a>
            <a href="admin?action=view_submissions">RECORDS</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.4rem 1rem; font-size: 0.75rem;">TERMINATE</a>
        </div>
    </nav>

    <div class="container fade-in">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 3.5rem;">
            <div>
                <h1 style="font-size: 2.5rem; letter-spacing: -2px; text-transform: uppercase;">Architecture</h1>
                <p class="text-muted" style="font-weight: 600; font-size: 0.85rem;">MANAGE CENTRAL CODING REPOSITORY</p>
            </div>
            <a href="add_question.jsp" class="btn btn-success" style="padding: 0.85rem 1.5rem;">
                <span style="margin-right: 0.75rem;">+</span> NEW DATA NODE
            </a>
        </div>

        <% if(questions != null && !questions.isEmpty()) { %>
            <div class="grid">
                <% for(Question q : questions) { %>
                    <div class="tilt-card" data-tilt data-tilt-max="15" data-tilt-speed="400" data-tilt-glare data-tilt-max-glare="0.2">
                        <div class="tilt-card-content">
                            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem;">
                                <span class="badge badge-primary">#NODE-<%= q.getQuestionId() %></span>
                                <div class="badge" style="background: rgba(99, 102, 241, 0.1); border-color: var(--primary); color: var(--primary);">
                                    <%= q.getTotalMarks() %> POINTS
                                </div>
                            </div>
                            
                            <h3 style="margin-bottom: 2rem; font-size: 1.25rem; letter-spacing: -0.5px;"><%= q.getTitle() %></h3>
                            
                            <div style="display: flex; gap: 0.75rem; margin-top: auto;">
                                <a href="add_testcase.jsp?question_id=<%= q.getQuestionId() %>" class="btn btn-primary" style="flex: 1; font-size: 0.7rem; padding: 0.6rem;">UNIT TESTS</a>
                                <a href="admin?action=delete_question&id=<%= q.getQuestionId() %>" class="btn btn-danger" style="flex: 1; font-size: 0.7rem; padding: 0.6rem;" onclick="return confirm('DESTROY THIS DATA NODE?')">DESTROY</a>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } else { %>
            <div class="card" style="text-align: center; padding: 5rem;">
                <p class="text-muted" style="font-size: 1.1rem; font-weight: 600;">NO DATA NODES DETECTED. INITIALIZE NEW CHALLENGE TO PROCEED.</p>
            </div>
        <% } %>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            if (window.aces3D) {
                window.aces3D.initBackground('three-bg');
            }
            // Initialize vanilla-tilt for all tilt elements
            VanillaTilt.init(document.querySelectorAll("[data-tilt]"));
        });
    </script>
</body>
</html>