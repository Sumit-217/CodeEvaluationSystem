<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.aces.engine.CodeEvaluator.EvaluationResult" %>
<%@ page import="com.aces.model.Question" %>
<%@ page import="com.aces.model.User" %>
<% 
    User user = (User) session.getAttribute("user"); 
    if (user == null || !"student".equals(user.getRole())) {
        response.sendRedirect("index.jsp"); 
        return; 
    } 
    EvaluationResult evalResult = (EvaluationResult) request.getAttribute("evalResult"); 
    Question q = (Question) request.getAttribute("question"); 
    if (evalResult == null || q == null) { 
        response.sendRedirect("student?action=dashboard"); 
        return; 
    } 
    boolean allPassed = evalResult.getStatus().contains("Passed All"); 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Result - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .result-hero {
            text-align: center;
            padding: 3rem 2rem;
            border-radius: var(--radius);
            margin-bottom: 2.5rem;
            position: relative;
            overflow: hidden;
        }
        .result-hero.success {
            background: linear-gradient(135deg, #ecfdf5 0%, #d1fae5 100%);
            border: 1px solid #6ee7b7;
        }
        .result-hero.failed {
            background: linear-gradient(135deg, #fef2f2 0%, #fee2e2 100%);
            border: 1px solid #fca5a5;
        }
        .score-circle {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            background: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            margin: 1.5rem auto;
            box-shadow: var(--shadow-lg);
        }
        .score-val {
            font-size: 2.5rem;
            font-weight: 800;
            color: var(--text-main);
            line-height: 1;
        }
        .score-total {
            font-size: 1rem;
            color: var(--text-muted);
            font-weight: 600;
        }
    </style>
    <script src="js/theme.js"></script>
</head>
<body>
    <nav class="navbar">
        <a href="student?action=dashboard" class="navbar-brand">ACES DASHBOARD</a>
        <div class="navbar-nav">
            <a href="student?action=dashboard">Challenges</a>
            <a href="student?action=history">My Submissions</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.5rem 1rem; margin-left: 1rem;">Logout</a>
        </div>
    </nav>

    <div class="container fade-in" style="max-width: 900px;">
        <div style="margin-bottom: 2.5rem;">
            <h1>Evaluation Summary</h1>
            <p class="text-muted">Problem: <strong style="color: var(--text-main);"><%= q.getTitle() %></strong></p>
        </div>

        <div class="result-hero <%= allPassed ? "success" : "failed" %>">
            <h2 style="color: <%= allPassed ? "#065f46" : "#991b1b" %>; margin-bottom: 0.5rem;">
                <%= allPassed ? "🎉 Perfect Score!" : "Keep Trying!" %>
            </h2>
            <p style="color: <%= allPassed ? "#065f46" : "#991b1b" %>; opacity: 0.8; font-weight: 500;">
                <%= evalResult.getStatus() %>
            </p>

            <div class="score-circle">
                <span class="score-val"><%= String.format("%.0f", evalResult.getScore()) %></span>
                <span class="score-total">/ <%= q.getTotalMarks() %></span>
            </div>

            <p style="font-weight: 600; font-size: 1.1rem; color: var(--text-main);">
                Passed <span style="color: var(--primary);"><%= evalResult.getPassedCount() %></span> Test Cases
            </p>
        </div>

        <% if (evalResult.getFeedback() != null && !evalResult.getFeedback().isEmpty()) { %>
            <div class="card" style="border-left: 5px solid var(--danger);">
                <h3 style="font-size: 1.1rem; color: var(--danger); margin-bottom: 1.5rem; display: flex; align-items: center;">
                    <span style="margin-right: 0.75rem;">📋</span> Feedback & System Output
                </h3>
                <div class="code-editor" style="background: #0f172a; padding: 1.5rem; max-height: 400px; overflow-y: auto;">
                    <pre style="margin: 0; white-space: pre-wrap;"><%= evalResult.getFeedback() %></pre>
                </div>
            </div>
        <% } %>

        <div style="display: flex; gap: 1rem; justify-content: center; margin-top: 3rem;">
            <a href="student?action=history" class="btn" style="background: white; color: var(--text-main); border: 1px solid #e2e8f0; box-shadow: none;">View History</a>
            <a href="student?action=dashboard" class="btn btn-success" style="padding: 0.75rem 2.5rem;">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>