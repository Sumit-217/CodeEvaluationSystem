<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .register-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 2rem;
        }
        .register-card {
            width: 100%;
            max-width: 500px;
        }
    </style>
    <script src="js/theme.js"></script>
</head>
<body>
    <div class="register-wrapper">
        <div class="card register-card fade-in">
            <h2 style="text-align: center; margin-bottom: 0.5rem;">Create account</h2>
            <p class="text-muted" style="text-align: center; margin-bottom: 2.5rem;">Join ACES to start submitting code</p>
            
            <% if(request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <span style="font-size: 1.2rem; margin-right: 0.75rem;">⚠️</span>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form action="auth" method="POST">
                <input type="hidden" name="action" value="register">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" class="form-control" placeholder="John Doe" required>
                </div>
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" class="form-control" placeholder="john@example.com" required>
                </div>
                <div class="form-group" style="margin-bottom: 2rem;">
                    <label>Password</label>
                    <input type="password" name="password" class="form-control" placeholder="At least 6 characters" required minlength="6">
                </div>
                <button type="submit" class="btn" style="width: 100%;">Create Account</button>
            </form>
            
            <p style="margin-top: 2rem; font-size: 0.95rem; text-align: center; color: var(--text-muted);">
                Already have an account? <a href="index.jsp" style="color: var(--primary); font-weight: 600; text-decoration: none;">Sign in</a>
            </p>
        </div>
    </div>
</body>
</html>
