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
    <style>
        .search-container {
            margin-bottom: 2.5rem;
            max-width: 600px;
        }
        .question-card {
            display: flex;
            flex-direction: column;
            height: 100%;
            margin-bottom: 0;
            padding: 2rem;
        }
    </style>
    <script src="js/theme.js"></script>
</head>
<body>
    <nav class="navbar">
        <a href="student?action=dashboard" class="navbar-brand">ACES DASHBOARD</a>
        <div class="navbar-nav">
            <span style="font-weight: 600; color: var(--text-main); margin-right: 1rem;">Student: <%= user.getName() %></span>
            <a href="student?action=dashboard" style="color: var(--primary);">Challenges</a>
            <a href="student?action=history">My Submissions</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.5rem 1rem; margin-left: 1rem;">Logout</a>
        </div>
    </nav>

    <div class="container fade-in">
        <div style="margin-bottom: 3rem;">
            <h1>Available Challenges</h1>
            <p class="text-muted">Master your programming skills by solving these problems</p>
        </div>

        <div class="search-container">
            <input type="text" id="searchInput" class="form-control" placeholder="Search for challenges by title..." onkeyup="filterQuestions()">
        </div>

        <div id="questionGrid" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 2rem;">
            <% if(questions != null && !questions.isEmpty()) { 
                for(Question q : questions) { %>
                <div class="card question-card" data-title="<%= q.getTitle().toLowerCase() %>">
                    <h3 style="margin-bottom: 0.75rem;"><%= q.getTitle() %></h3>
                    <p class="text-muted" style="margin-bottom: 1.5rem; font-size: 0.95rem; line-height: 1.6;">
                        <%= q.getDescription().length() > 120 ? q.getDescription().substring(0, 120) + "..." : q.getDescription() %>
                    </p>
                    <div style="margin-top: auto; display: flex; justify-content: space-between; align-items: center; padding-top: 1.5rem; border-top: 1px solid #f1f5f9;">
                        <span class="badge badge-success" style="font-size: 0.8rem;"><%= q.getTotalMarks() %> Marks</span>
                        <a href="student?action=solve&id=<%= q.getQuestionId() %>" class="btn">Solve Now</a>
                    </div>
                </div>
            <% } } else { %>
                <div style="grid-column: 1/-1; text-align: center; padding: 3rem;">
                    <p class="text-muted" style="font-size: 1.1rem;">No challenges available at the moment. Check back later!</p>
                </div>
            <% } %>
        </div>
    </div>

    <script>
        function filterQuestions() {
            const input = document.getElementById('searchInput');
            const filter = input.value.toLowerCase();
            const grid = document.getElementById('questionGrid');
            const cards = grid.getElementsByClassName('question-card');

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