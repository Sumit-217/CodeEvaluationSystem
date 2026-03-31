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
            <a href="admin?action=dashboard">QUESTIONS</a>
            <a href="admin?action=view_submissions">RECORDS</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.4rem 1rem; font-size: 0.75rem;">TERMINATE</a>
        </div>
    </nav>

    <div class="container fade-in" style="max-width: 800px;">
        <div style="margin-bottom: 3.5rem;">
            <div style="display: flex; align-items: center; gap: 1.5rem;">
                <span class="badge badge-primary" style="padding: 0.6rem 1rem;">Q-NODE #<%= questionId %></span>
                <h1 style="margin: 0; font-size: 2rem; letter-spacing: -1.5px; text-transform: uppercase;">UNIT TEST CONFIG</h1>
            </div>
            <p class="text-muted" style="margin-top: 0.5rem; font-weight: 600; font-size: 0.85rem;">DEFINE INPUT/OUTPUT PAIRS FOR AUTOMATED EVALUATION</p>
        </div>

        <% if(request.getParameter("success") != null) { %>
            <div class="alert alert-success">
                <div id="sphere-node" class="sphere-container"></div>
                <div style="flex: 1;">
                    <h4 style="color: var(--success); text-transform: uppercase; letter-spacing: -0.5px; margin-bottom: 0.25rem;">SUCCESS SPHERE DETECTED</h4>
                    <p style="font-size: 0.85rem; font-weight: 600; opacity: 0.8;">Test case added successfully! System ready for next entry.</p>
                </div>
            </div>
            <script>
                document.addEventListener('DOMContentLoaded', () => {
                    if (window.aces3D) {
                        window.aces3D.initSuccessSphere('sphere-node');
                    }
                });
            </script>
        <% } %>

        <div class="card">
            <form action="admin" method="POST">
                <input type="hidden" name="action" value="add_testcase">
                <input type="hidden" name="question_id" value="<%= questionId %>">

                <div class="form-group">
                    <label>Standard Input Data</label>
                    <textarea name="input_data" class="form-control" style="font-family: 'Fira Code', monospace; min-height: 120px;" placeholder="e.g., 5 10"></textarea>
                    <p style="margin-top: 1rem; font-size: 0.75rem; color: var(--text-muted); font-weight: 600;">(LEAVE BLANK IF NO MANUAL INPUT REQUIRED)</p>
                </div>

                <div class="form-group" style="margin-bottom: 2.5rem;">
                    <label>Expected Standard Output</label>
                    <textarea name="expected_output" class="form-control" required style="font-family: 'Fira Code', monospace; min-height: 120px;" placeholder="e.g., 15"></textarea>
                    <p style="margin-top: 1rem; font-size: 0.75rem; color: var(--text-muted); font-weight: 600;">(STRICT CHARACTER MATCHING ENABLED)</p>
                </div>

                <div style="display: flex; gap: 1.5rem; justify-content: flex-end; align-items: center;">
                    <a href="admin?action=dashboard" class="text-muted" style="text-decoration: none; font-size: 0.85rem; font-weight: 700; text-transform: uppercase;">BACK TO CORE</a>
                    <button type="submit" class="btn btn-primary" style="padding: 1rem 2.5rem;">SAVE DATA NODE</button>
                </div>
            </form>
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