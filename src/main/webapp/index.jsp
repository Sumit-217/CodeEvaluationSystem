<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
    <script src="js/three-scenes.js" defer></script>
    <style>
        .login-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 2rem;
            position: relative;
            z-index: 10;
        }
        .login-card {
            width: 100%;
            max-width: 450px;
        }
    </style>
</head>
<body>
    <div id="three-bg"></div>

    <nav class="navbar fade-in">
        <a href="index.jsp" class="navbar-brand">
            <span style="font-size: 1.5rem;">⬢</span> ACES SYSTEM
        </a>
        <div class="navbar-nav">
            <a href="register.jsp">Register</a>
            <a href="index.jsp" class="btn btn-primary" style="padding: 0.5rem 1.25rem;">Login</a>
        </div>
    </nav>

    <div class="login-wrapper">
        <div class="card login-card fade-in">
            <h2 style="text-align: center; margin-bottom: 0.5rem; letter-spacing: -1px;">AUTHENTICATION</h2>
            <p class="text-muted" style="text-align: center; margin-bottom: 2.5rem; font-size: 0.85rem; font-weight: 600;">ENTER SECURE CREDENTIALS TO ACCESS SYSTEM</p>
            
            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            <% if(request.getAttribute("message") != null) { %>
                <div class="alert alert-success">
                    <%= request.getAttribute("message") %>
                </div>
            <% } %>

            <form action="auth" method="POST">
                <input type="hidden" name="action" value="login">
                <div class="form-group">
                    <label>Email ID</label>
                    <input type="email" name="email" class="form-control" placeholder="admin@aces.io" required>
                </div>
                <div class="form-group" style="margin-bottom: 2rem;">
                    <label>Passphrase</label>
                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>
                <button type="submit" class="btn" style="width: 100%; padding: 1rem;">Initialize Session</button>
            </form>
            
            <p style="margin-top: 2rem; font-size: 0.85rem; text-align: center; color: var(--text-muted); font-weight: 600;">
                NO ACCOUNT? <a href="register.jsp" style="color: var(--primary); font-weight: 800; text-decoration: none;">CREATE IDENTITY</a>
            </p>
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
