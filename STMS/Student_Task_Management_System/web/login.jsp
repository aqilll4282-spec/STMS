<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>STMS - Login</title>
    <link rel="stylesheet" href="style.css">
    <script src="validation.js"></script>
</head>
<body>
    <div class="container">
        <div class="form-container">
            <h1>Student Task Management System</h1>
            <h2>Login</h2>
            
            <% if (request.getParameter("registered") != null) { %>
                <div class="success-msg">Registration successful! Please login.</div>
            <% } %>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error-msg"><%= request.getAttribute("error") %></div>
            <% } %>
            
            <form action="login" method="post" onsubmit="return validateLoginForm()">
                <div class="form-group">
                    <label>Email:</label>
                    <input type="email" name="email" id="email" required>
                </div>
                <div class="form-group">
                    <label>Password:</label>
                    <input type="password" name="password" id="password" required>
                </div>
                <button type="submit">Login</button>
            </form>
            <p>Don't have an account? <a href="register">Register here</a></p>
        </div>
    </div>
</body>
</html>
