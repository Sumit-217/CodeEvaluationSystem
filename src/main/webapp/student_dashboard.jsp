<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.aces.model.Question" %>
<%@ page import="com.aces.model.User" %>
<% 
    User user = (User) session.getAttribute("user"); 
    if (user == null || !"student".equals(user.getRole())) {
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
    <title>Student Dashboard - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.1/vanilla-tilt.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
    <script src="js/three-scenes.js" defer></script>
</head>
<body>
    <div id="three-bg"></div>

    <nav class="navbar fade-in">
        <a href="student?action=dashboard" class="navbar-brand">
            <span style="font-size: 1.5rem;">⌬</span> STUDENT PORTAL
        </a>
        <div class="navbar-nav">
            <span style="font-weight: 700; color: var(--text-main); font-size: 0.8rem; text-transform: uppercase;">IDENTITY: <%= user.getName() %></span>
            <a href="student?action=dashboard" style="color: var(--primary);">CHALLENGES</a>
            <a href="student?action=history">MY RECORDS</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.4rem 1rem; font-size: 0.75rem;">TERMINATE</a>
        </div>
    </nav>

    <div class="container fade-in">
        <div style="margin-bottom: 3.5rem;">
            <h1 style="font-size: 2.5rem; letter-spacing: -2px; text-transform: uppercase;">Central Repository</h1>
            <p class="text-muted" style="font-weight: 600; font-size: 0.85rem;">INITIALIZE CODING CHALLENGES TO ENHANCE NEURAL PATTERNS</p>
        </div>

        <div style="margin-bottom: 2.5rem; max-width: 600px;">
            <label id="searchLabel" class="form-group" style="margin-bottom: 0.5rem; display: block; font-size: 0.7rem; font-weight: 800; color: var(--text-muted);">FILTER CHALLENGES</label>
            <input type="text" id="searchInput" class="form-control" placeholder="Search by node title..." onkeyup="filterQuestions()">
        </div>

        <div id="questionGrid" class="grid">
            <% if(questions != null && !questions.isEmpty()) { 
                for(Question q : questions) { %>
                <div class="tilt-card question-card" data-title="<%= q.getTitle().toLowerCase() %>" data-tilt data-tilt-max="10" data-tilt-speed="400" data-tilt-glare data-tilt-max-glare="0.1">
                    <div class="tilt-card-content">
                        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem;">
                            <span class="badge badge-primary">Q-NODE #<%= q.getQuestionId() %></span>
                            <div class="badge badge-success"><%= q.getTotalMarks() %> SCORE</div>
                        </div>
                        
                        <h3 style="margin-bottom: 1rem; font-size: 1.25rem; letter-spacing: -0.5px;"><%= q.getTitle() %></h3>
                        <p class="text-muted" style="margin-bottom: 2.5rem; font-size: 0.85rem; line-height: 1.6; font-weight: 500;">
                            <%= q.getDescription().length() > 100 ? q.getDescription().substring(0, 100) + "..." : q.getDescription() %>
                        </p>
                        
                        <div style="margin-top: auto; border-top: 1px solid #222; padding-top: 1.5rem;">
                            <a href="student?action=solve&id=<%= q.getQuestionId() %>" class="btn btn-primary" style="width: 100%;">SOLVE CHALLENGE</a>
                        </div>
                    </div>
                </div>
            <% } } else { %>
                <div class="card" style="grid-column: 1/-1; text-align: center; padding: 5rem;">
                    <p class="text-muted" style="font-size: 1.1rem; font-weight: 600;">NO CHALLENGES DETECTED IN THE REPOSITORY.</p>
                </div>
            <% } %>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            if (window.aces3D) {
                window.aces3D.initBackground('three-bg');
            }
            VanillaTilt.init(document.querySelectorAll("[data-tilt]"));
        });

        function filterQuestions() {
            const input = document.getElementById('searchInput');
            const filter = input.value.toLowerCase();
            const cards = document.getElementsByClassName('question-card');

            for (let i = 0; i < cards.length; i++) {
                const title = cards[i].getAttribute('data-title');
                if (title.includes(filter)) {
                    cards[i].style.display = "";
                } else {
                    cards[i].style.display = "none";
                }
            }
        }
    </script>
</body>
</html>