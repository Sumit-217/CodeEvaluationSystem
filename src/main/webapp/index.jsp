<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .login-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 2rem;
        }
        .login-card {
            width: 100%;
            max-width: 450px;
        }
    </style>
    <script src="js/theme.js"></script>
</head>
<body>
    <div class="login-wrapper">
        <div class="card login-card fade-in">
            <h2 style="text-align: center; margin-bottom: 0.5rem;">Welcome back</h2>
            <p class="text-muted" style="text-align: center; margin-bottom: 2.5rem;">Please enter your details to sign in</p>
            
            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <span style="font-size: 1.2rem; margin-right: 0.75rem;">⚠️</span>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            <% if(request.getAttribute("message") != null) { %>
                <div class="alert alert-success">
                    <span style="font-size: 1.2rem; margin-right: 0.75rem;">✅</span>
                    <%= request.getAttribute("message") %>
                </div>
            <% } %>

            <form action="auth" method="POST">
                <input type="hidden" name="action" value="login">
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" class="form-control" placeholder="admin@aces.com" required>
                </div>
                <div class="form-group" style="margin-bottom: 2rem;">
                    <label>Password</label>
                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>
                <button type="submit" class="btn" style="width: 100%;">Sign In</button>
            </form>
            
            <p style="margin-top: 2rem; font-size: 0.95rem; text-align: center; color: var(--text-muted);">
                Don't have an account? <a href="register.jsp" style="color: var(--primary); font-weight: 600; text-decoration: none;">Create account</a>
            </p>
        </div>
    </div>
</body>
</html>
