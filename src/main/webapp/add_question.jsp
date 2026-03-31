<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.aces.model.User" %>
<% 
    User user = (User) session.getAttribute("user"); 
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("index.jsp"); 
        return; 
    } 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Challenge - ACES</title>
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

    <div class="container fade-in" style="max-width: 900px;">
        <div style="margin-bottom: 3.5rem;">
            <h1 style="font-size: 2.3rem; letter-spacing: -1.5px; text-transform: uppercase;">INITIALIZE NEW DATA NODE</h1>
            <p class="text-muted" style="font-weight: 600; font-size: 0.85rem;">DEFINE SPECIFICATIONS FOR CENTRAL CODING CHALLENGE</p>
        </div>

        <div class="card">
            <form action="admin" method="POST">
                <input type="hidden" name="action" value="add_question">

                <div class="form-group">
                    <label>Node Title</label>
                    <input type="text" name="title" class="form-control" required placeholder="e.g., QUANTUM ALGORITHM A-1">
                </div>

                <div class="form-group">
                    <label>Mission Specification (Description)</label>
                    <textarea name="description" class="form-control" required placeholder="ENTER PROBLEM OBJECTIVES..." style="min-height: 180px;"></textarea>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 2rem;">
                    <div class="form-group">
                        <label>Input Sequence Protocol</label>
                        <textarea name="input_format" class="form-control" required placeholder="DESCRIBE INPUT DATA FORMAT..." style="min-height: 100px;"></textarea>
                    </div>
                    <div class="form-group">
                        <label>Output Sequence Protocol</label>
                        <textarea name="output_format" class="form-control" required placeholder="DESCRIBE EXPECTED RESPONSE..." style="min-height: 100px;"></textarea>
                    </div>
                </div>

                <div style="display: flex; justify-content: space-between; align-items: flex-end; margin-top: 2rem;">
                    <div class="form-group" style="width: 180px; margin-bottom: 0;">
                        <label>Energy Points (Marks)</label>
                        <input type="number" name="total_marks" class="form-control" required min="1" max="100" value="10">
                    </div>
                    
                    <div style="display: flex; gap: 1.5rem; align-items: center;">
                        <a href="admin?action=dashboard" class="text-muted" style="text-decoration: none; font-size: 0.85rem; font-weight: 700; text-transform: uppercase;">ABORT</a>
                        <button type="submit" class="btn btn-success" style="padding: 1rem 2rem;">COMMIT & SYNC UNIT TESTS</button>
                    </div>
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